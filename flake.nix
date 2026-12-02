{
  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
      inherit (inputs.nixpkgs) lib;

      treeOf =
        path:
        lib.fileset.toList (
          lib.fileset.fileFilter (file: file.hasExt "nix" && !(lib.hasPrefix "_" file.name)) ./${path}
        );
    in
    inputs.adios-flake.lib.mkFlake {
      inherit inputs self;
      systems = [ "x86_64-linux" ];

      flake = { moduleWithSystem, ... }: {
        nixosConfigurations = builtins.mapAttrs (
          hostname: _:
          lib.nixosSystem {
            modules = [ self.nixosModules.default ] ++ treeOf "hosts/${hostname}";
          }
        ) (builtins.readDir ./hosts);

        nixosModules.default = moduleWithSystem (
          { self', ... }: _: {
            _module.args = {
              inherit
                inputs
                self
                self'
                treeOf
                ;
            };
            imports = treeOf "modules/nixos" ++ [
              inputs.disko.nixosModules.default
              inputs.hjem.nixosModules.default
              inputs.preservation.nixosModules.default
              inputs.secrets.nixosModules.default
              inputs.sops-nix.nixosModules.default
            ];
          }
        );

        hjemModules.default = moduleWithSystem (
          { self', ... }: { pkgs, ... }: {
            _module.args = { inherit inputs self' pkgs; };
            imports = treeOf "modules/hjem" ++ [
              inputs.secrets.hjemModules.default
            ];
          }
        );

        overlays.default = lib.composeManyExtensions (map import (treeOf "overlays"));

        templates = builtins.mapAttrs (language: _: {
          path = ./templates/${language};
          description = "A template for ${language}";
        }) (builtins.readDir ./templates);
      };

      perSystem =
        { inputs', pkgs, ... }:
        let
          pkgs' = pkgs.extend self.overlays.default;
        in
        {
          legacyPackages = pkgs';

          packages = lib.packagesFromDirectoryRecursive {
            callPackage = pkgs'.newScope inputs';
            directory = ./pkgs;
          };

          devShells.default = pkgs'.callPackage ./shell.nix { };
          formatter = pkgs'.treefmt.withConfig (import ./ci/treefmt.nix { inherit pkgs lib; });
        };
    };
}
