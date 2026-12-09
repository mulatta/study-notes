{
  description = "study notes";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      inherit (nixpkgs) lib;

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      eachSystem = lib.genAttrs systems;

      packageNames = builtins.attrNames (
        lib.filterAttrs (_name: type: type == "directory") (builtins.readDir ./packages)
      );

      packagePath = name: ./packages + "/${name}/package.nix";

      isPythonPackage = name: (builtins.functionArgs (import (packagePath name))) ? buildPythonPackage;

      pythonPackageNames = lib.filter isPythonPackage packageNames;

      otherPackageNames = lib.filter (name: !isPythonPackage name) packageNames;

      overlay = import ./overlays {
        inherit
          lib
          packagePath
          pythonPackageNames
          otherPackageNames
          ;
      };

      pkgsFor = eachSystem (
        system:
        import nixpkgs {
          inherit system;
          overlays = [ overlay ];
        }
      );

      packages = eachSystem (
        system:
        let
          pkgs = pkgsFor.${system};
        in
        lib.genAttrs pythonPackageNames (name: pkgs.python3Packages.${name})
        // lib.genAttrs otherPackageNames (name: pkgs.${name})
      );

      formatter = eachSystem (system: packages.${system}.formatter);

      devShells = eachSystem (system: {
        default = import ./devshell.nix { pkgs = pkgsFor.${system}; };
      });
    in
    {
      inherit packages devShells formatter;

      overlays.default = overlay;

      checks = eachSystem (
        system:
        lib.mapAttrs' (name: pkg: lib.nameValuePair "pkgs-${name}" pkg) packages.${system}
        // {
          devshell-default = devShells.${system}.default;
          formatting = formatter.${system}.check self;
        }
      );
    };
}
