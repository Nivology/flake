{
  outputs =
    { upstream, ... }:
    let
      inherit (import "${upstream}/.tack") nixpkgs;
      inherit (nixpkgs) lib;

      forAllSystems =
        apply:
        lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: apply nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.callPackage ./shell.nix { };
      });

      formatter = forAllSystems (
        pkgs: pkgs.treefmt.withConfig (import ./treefmt.nix { inherit pkgs lib; })
      );
    };

  inputs.upstream = {
    url = "github:Nivology/flake";
    flake = false;
  };
}
