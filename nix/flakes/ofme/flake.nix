{
  description = "Run OFMELauncher.jar (OnlineFix Linux Launcher)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          # JavaFX 8's build still references gtk2 even when we only
          # run it with the GTK 3 backend. Keep the broken-mark handler
          # so evaluation passes; it does not affect the runtime.
          config.problems.handlers."gtk+".broken = "ignore";
        };

        jar = ./OFMELauncher.jar;

        # Back to Zulu 8 + JavaFX 8: the launcher's FXML is loaded via
        # InputStream by DevelNext, which JavaFX 17 rejects with
        # "LoadException: unknown path". JavaFX 8 is what it was built for.
        jdk = pkgs.zulu8.override {
          enableJavaFX = true;
        };

        launcher = pkgs.writeShellScriptBin "ofme-launcher" ''
          set -eu

          unset LD_PRELOAD

          export GDK_BACKEND=x11
          export _JAVA_AWT_WM_NONREPARENTING=1
          export GSETTINGS_BACKEND=memory

          state="$HOME/.local/share/OFMELauncher"
          mkdir -p "$state"
          cp -f ${jar} "$state/OFMELauncher.jar"
          cd "$state"

          exec ${jdk}/bin/java \
            -Djdk.gtk.version=3 \
            -Dprism.lcdtext=false \
            -Dprism.text=t2k -Dprism.order=es2,sw -Dprism.forceGPU=true \
            -jar OFMELauncher.jar "$@"
        '';
        fhs = pkgs.buildFHSEnv {
          name = "ofme-launcher";

          targetPkgs =
            pkgs: with pkgs; [
              # GTK 3 stack — JavaFX 8 will use this because of
              # -Djdk.gtk.version=3 above. No gtk2 needed at runtime.
              gtk3
              glib

              # X11 core
              libX11
              libXext
              libXrender
              libXtst
              libXi
              libXxf86vm

              # Rendering / fonts
              fontconfig
              freetype
              libGL
              mesa
              vulkan-loader

              # Audio
              alsa-lib
              pulseaudio

              zlib
            ];

          multiPkgs =
            pkgs: with pkgs; [
              alsa-lib
              libGL
              libX11
              libXext
              libXrender
              libXtst
              libXi
              libXcursor
              libXrandr
              libXinerama
              libXxf86vm
              libXcomposite
              libXdamage
              vulkan-loader
              mesa
              zlib
            ];

          runScript = "${launcher}/bin/ofme-launcher";
        };
      in
      {
        packages.default = fhs;
        apps.default = {
          type = "app";
          program = "${fhs}/bin/ofme-launcher";
        };
      }
    );
}
