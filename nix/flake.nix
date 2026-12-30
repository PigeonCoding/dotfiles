{
  description = "Pigeon's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, zen-browser, ... }:
    let
      mkSystem = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = {
          inputs = { inherit nixpkgs zen-browser; };
        };
        modules = [ ./configuration.nix ];
      };
    in {
      nixosConfigurations = {
        Tower = mkSystem;
        NixOS = mkSystem;
      };
    };
}
