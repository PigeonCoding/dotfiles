{
  description = "Mister Download Manager packaged for Nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f (import nixpkgs { inherit system; }));
      package = pkgs: pkgs.callPackage ./package.nix { };
    in
    {
      packages = forAllSystems (pkgs: rec {
        misterdownloadmanager = package pkgs;
        default = misterdownloadmanager;
      });

      overlays.default = final: _prev: {
        misterdownloadmanager = package final;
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
