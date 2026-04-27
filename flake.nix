{
  description = "Ferron Nix module";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      lib = nixpkgs.lib;
    in
    {
      packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.ferron;

      nixosModules.ferron = import ./ferron-module.nix { inherit lib; };
    };
}
