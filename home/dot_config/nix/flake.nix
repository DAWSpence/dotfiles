{
  description = "Install packages defined in packages.nix for dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        selectedPackages = import ./packages.nix { inherit pkgs; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = selectedPackages;
        };

        packages.default = pkgs.buildEnv {
          name = "dotfiles-pkgs";
          paths = selectedPackages;
        };
      }
    );
}
