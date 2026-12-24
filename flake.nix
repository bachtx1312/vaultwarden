{
  description = "Vaultwarden server (custom fork)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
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
      in
      {
        packages = rec {
          vaultwarden = pkgs.callPackage ./package.nix { };
          default = vaultwarden;
        };

        formatter = pkgs.nixfmt-tree;
      }
    );
}
