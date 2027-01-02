{
  # modified from https://github.com/ndfined-crp/freesmlauncher-nix
  description = "Freesm Launcher";

  nixConfig = {
    extra-substituters = [ "https://freesmlauncher-nix.cachix.org" ];
    extra-trusted-public-keys = [
      "freesmlauncher-nix.cachix.org-1:nsRIbz74zh54nqjYmHSTrCrAYX731hKK3dmAY6plXiM="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    libnbtplusplus = {
      url = "github:FreesmTeam/libnbtplusplus/687e43031df0dc641984b4256bcca50d5b3f7de3";
      flake = false;
    };
  };

  outputs =
    inputs:
    let
      inherit (inputs) nixpkgs libnbtplusplus;

      nixpkgsFor = system: nixpkgs;

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forEachSystem = nixpkgs.lib.genAttrs systems;

      # Remove the `--prefix FREESMLAUNCHER_JAVA_PATHS : <store paths>` block
      # from qtWrapperArgs so the launcher only sees our stable symlinks.
      dropJavaPathsPrefix =
        args:
        let
          drop4 = xs: builtins.tail (builtins.tail (builtins.tail (builtins.tail xs)));
          go =
            acc: xs:
            if xs == [ ] then
              acc
            else if
              builtins.length xs >= 4
              && builtins.elemAt xs 0 == "--prefix"
              && builtins.elemAt xs 1 == "FREESMLAUNCHER_JAVA_PATHS"
            then
              go acc (drop4 xs)
            else
              go (acc ++ [ (builtins.head xs) ]) (builtins.tail xs);
        in
        go [ ] args;
    in
    {
      packages = forEachSystem (
        system:
        let
          pkgs = import (nixpkgsFor system) { inherit system; };

          freesmlauncher-unwrapped = pkgs.kdePackages.callPackage ./package/unwrapped.nix {
            inherit libnbtplusplus;
          };

          freesmlauncher =
            (pkgs.kdePackages.callPackage ./package {
              unwrapped = freesmlauncher-unwrapped;
            }).overrideAttrs
              (old: {
                qtWrapperArgs = dropJavaPathsPrefix (old.qtWrapperArgs or [ ]);

                postFixup =
                  (old.postFixup or "")
                  + pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isLinux ''
                    mv "$out/bin/freesmlauncher" "$out/bin/.freesmlauncher-qt"
                    cat > "$out/bin/freesmlauncher" <<'EOF'
                    #!/bin/sh
                    set -eu
                    JDK_DIR="''${XDG_DATA_HOME:-''${HOME:-/tmp}/.local/share}/freesmlauncher/nix-jdks"
                    mkdir -p "$JDK_DIR"
                    ln -sfn "${pkgs.jdk8}/bin/java"  "$JDK_DIR/jdk8"
                    ln -sfn "${pkgs.jdk17}/bin/java" "$JDK_DIR/jdk17"
                    ln -sfn "${pkgs.jdk21}/bin/java" "$JDK_DIR/jdk21"
                    ln -sfn "${pkgs.jdk25}/bin/java" "$JDK_DIR/jdk25"
                    export FREESMLAUNCHER_JAVA_PATHS="$JDK_DIR/jdk8:$JDK_DIR/jdk17:$JDK_DIR/jdk21:$JDK_DIR/jdk25"
                    exec "${placeholder "out"}/bin/.freesmlauncher-qt" "$@"
                    EOF
                    chmod +x "$out/bin/freesmlauncher"
                  '';
              });
        in
        {
          inherit freesmlauncher freesmlauncher-unwrapped;
          default = freesmlauncher;
        }
      );
    };
}
