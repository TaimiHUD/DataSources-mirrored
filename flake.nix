{
  description = "TaimiHUD remote data mirrors";
  inputs = {
    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils = {
      url = "github:numtide/flake-utils";
    };
  };

  outputs = { self, flake-utils, nixpkgs, ... }@inputs: let
    nixlib = nixpkgs.lib;
    mkSystem = system: let
      legacyPackages = self.legacyPackages.${system};
      inherit (legacyPackages) pkgs;
      taco = pkgs.callPackages self.lib.mkTaco { };
      tacoPackage = taco: (nixlib.last (builtins.attrValues taco.versions)).src;
      tacoPackages = builtins.mapAttrs (_: tacoPackage) taco;
    in {
      packages = {
        inherit (tacoPackages)
          gw2taco
          reactif-en reactif-fr
          tryhard
        ;
      };
      legacyPackages = {
        pkgs = nixpkgs.legacyPackages.${system} or (import nixpkgs {
          inherit system;
        });
        inherit taco;
      };
    };
    systems = flake-utils.lib.eachDefaultSystem mkSystem;
  in {
    inherit (systems) legacyPackages packages;
    lib = {
      mkTaco = import ./taco;
    };
  };
}
