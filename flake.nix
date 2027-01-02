{
  description = "Pigeon's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    mister-download-manager = {
      url = "path:./nix/flakes/mister-download-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ofme-launcher = {
      url = "path:./nix/flakes/ofme";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    onlinefix-launcher-installer = {
      url = "path:./nix/flakes/ofli";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    helium-browser = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesmlauncher = {
      url = "path:./nix/flakes/freesmlauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      inputPackagesOverlay = final: prev: {
        helium-browser = inputs.helium-browser.packages.${final.stdenv.hostPlatform.system}.default;
        mister-download-manager =
          inputs.mister-download-manager.packages.${final.stdenv.hostPlatform.system}.default;
        ofme-launcher = inputs.ofme-launcher.packages.${final.stdenv.hostPlatform.system}.default;
        onlinefix-launcher-installer =
          inputs.onlinefix-launcher-installer.packages.${final.stdenv.hostPlatform.system}.default;
        freesmlauncher = inputs.freesmlauncher.packages.${final.stdenv.hostPlatform.system}.default;
      };

      substituters = [
        "https://cache.nixos.org"
        "https://freesmlauncher-nix.cachix.org"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "freesmlauncher-nix.cachix.org-1:nsRIbz74zh54nqjYmHSTrCrAYX731hKK3dmAY6plXiM="
      ];

      mkSystem =
        host:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            { nixpkgs.overlays = [ inputPackagesOverlay ]; }
            {
              nix.settings = {
                inherit substituters trusted-public-keys;
                trusted-users = [
                  "root"
                  "@wheel"
                ];
              };
            }
            ./nix/modules/hosts/${host}/main.nix
          ];
        };
    in
    {
      nixosConfigurations = {
        Tower = mkSystem "Tower";
        NixOS = mkSystem "VM";
        Perch = mkSystem "Perch";
      };
    };
}
