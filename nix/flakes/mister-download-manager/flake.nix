{
  description = "Mister Download Manager packaged for Nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];

      version = "0.6.1";
      hashes = {
        x86_64-linux = "sha256-srNbdX1XVpjpHLqPlAzYAE74Rhb51V1rSJbY/IxJ1eA=";
        aarch64-linux = "sha256-wrXEM+m28qBN+o8N7WHGou9teDxyCTT1pIY6JLOHA1I=";
      };

      mkPkg =
        pkgs:
        let
          sys = pkgs.stdenv.hostPlatform.system;
        in
        pkgs.callPackage ./package.nix {
          inherit version;
          hash = hashes.${sys} or lib.fakeHash;
        };

      forAllSystems = f: lib.genAttrs systems (system: f (import nixpkgs { inherit system; }));
    in
    {
      packages = forAllSystems (
        pkgs:
        let
          pkg = mkPkg pkgs;
        in
        {
          misterdownloadmanager = pkg;
          default = pkg;
        }
      );

      overlays.default = final: _prev: {
        misterdownloadmanager = mkPkg final;
      };

      nixosModules.default =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        {
          options.programs.misterdownloadmanager.enable = lib.mkEnableOption "Mister Download Manager";
          config = lib.mkIf config.programs.misterdownloadmanager.enable {
            environment.systemPackages = [
              self.packages.${pkgs.stdenv.hostPlatform.system}.misterdownloadmanager
            ];
          };
        };
    };
}
