{
  description = "study notes";

  nixConfig = {
    extra-substituters = [ "https://cache.mulatta.io" ];
    extra-trusted-public-keys = [
      "cache.mulatta.io-1:DrV+Oy2azNyVKM7ihhD1QoOetRUnW+1G6RWToUpSO4U="
    ];
    allow-import-from-derivation = false;
  };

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

      noteNames =
        if builtins.pathExists ./notes then
          builtins.attrNames (
            lib.filterAttrs (
              name: type: type == "directory" && builtins.pathExists (./notes + "/${name}/shell.nix")
            ) (builtins.readDir ./notes)
          )
        else
          [ ];

      noteShell =
        pkgs: path:
        import path {
          inherit pkgs;
          mkShell = import ./devshell.nix { inherit pkgs; };
        };

      devShells = eachSystem (
        system:
        let
          pkgs = pkgsFor.${system};
        in
        {
          default = import ./devshell.nix { inherit pkgs; } { };
        }
        // lib.genAttrs noteNames (name: noteShell pkgs (./notes + "/${name}/shell.nix"))
      );
    in
    assert lib.assertMsg (
      !lib.elem "default" noteNames
    ) "notes/default is reserved for the root devShell";
    {
      inherit packages devShells formatter;

      overlays.default = overlay;

      templates.default = {
        path = lib.fileset.toSource {
          root = ./.;
          fileset = lib.fileset.difference ./. (
            lib.fileset.unions [
              (lib.fileset.maybeMissing ./notes)
              (lib.fileset.maybeMissing ./.github)
            ]
          );
        };
        description = "Study workspace skeleton without notes";
      };

      templates.note = {
        path = ./templates/note;
        description = "A study topic; in this repository, run nix run .#new-topic -- <topic>";
      };

      checks = eachSystem (
        system:
        lib.mapAttrs' (name: pkg: lib.nameValuePair "pkgs-${name}" pkg) packages.${system}
        // {
          devshell-default = devShells.${system}.default;
          devshell-template-note = noteShell pkgsFor.${system} ./templates/note/shell.nix;
          formatting = formatter.${system}.check self;
          new-topic = pkgsFor.${system}.callPackage ./packages/new-topic/test.nix { };
        }
      );
    };
}
