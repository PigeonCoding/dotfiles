{
  description = "OnlineFix Linux Launcher installer (Java)";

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
        pkgs = import nixpkgs { inherit system; };

        makeself = ./onlinefix_launcher_installer;

        launcher = pkgs.writeShellScriptBin "onlinefix-launcher" ''
          set -eu

          export GDK_BACKEND=x11
          export _JAVA_AWT_WM_NONREPARENTING=1
          export GSETTINGS_BACKEND=memory

          # libgthread-2.0.so.0 comes from glib, but buildFHSEnv doesn't put
          # targetPkgs libraries on LD_LIBRARY_PATH automatically. The bundled
          # libglassgtk3.so has no RPATH, so it needs this explicitly.
          export LD_LIBRARY_PATH="${pkgs.glib.out}/lib:''${LD_LIBRARY_PATH:-}"

          state="''${XDG_DATA_HOME:-$HOME/.local/share}/OnlineFixInstaller"
          mkdir -p "$state"

          if [ ! -f "$state/installer.jar" ]; then
            ${makeself} --noexec --target "$state"
          fi

          cd "$state"

          exec ./jre/bin/java \
            -Djdk.gtk.version=3 \
            -Dprism.lcdtext=false \
            -Dprism.text=t2k -Dprism.order=es2,sw -Dprism.forceGPU=true \
            -jar installer.jar "$@"
            
        '';
        fhs = pkgs.buildFHSEnv {
          name = "onlinefix-launcher-installer";

          targetPkgs =
            pkgs: with pkgs; [
              # JavaFX 8 GTK3 backend. Pulls in glib, pango, cairo,
              # gdk-pixbuf, atk, fontconfig, freetype, and most of the
              # X11 libs transitively.
              gtk3

              # X11 libs JavaFX glass links directly and that aren't
              # reliably in gtk3's closure.
              libX11
              libXext
              libXrender
              libXtst
              libXi
              libXxf86vm

              # OpenGL for the prism es2 pipeline.
              libGL

              # Java Sound / JavaFX media.
              alsa-lib

              zlib

              # makeself --noexec shells out to these to unpack its payload.
              coreutils
              bash
              gnutar
              gzip
              xz
            ];

          runScript = "${launcher}/bin/onlinefix-launcher";
        };
      in
      {
        packages.default = fhs;

        apps.default = {
          type = "app";
          program = "${fhs}/bin/onlinefix-launcher-installer";
        };
      }
    );
}
