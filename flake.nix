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

  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      ...
    }:
    let
      mkSystem =
        host:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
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

      # packages = {
      #   ofme = ofme-launcher.packages.x86_64-linux.default;
      # };

      # apps = {
      #   entrypoint = ofme-launcher.apps.x86_64-linux.default;
      # };
    };
}
