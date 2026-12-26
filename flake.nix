{
  description = "Vaultwarden server (custom fork)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    flake-utils.url = "github:numtide/flake-utils";
    crane.url = "github:ipetkov/crane";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      crane,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        craneLib = crane.mkLib pkgs;
      in
      {
        packages = rec {
          vaultwarden = pkgs.callPackage ./package.nix { inherit craneLib; };
          default = vaultwarden;
        };

        formatter = pkgs.nixfmt-tree;
      }
    );
}
