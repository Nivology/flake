{
  fetchurl,
  lib,
  makeBinaryWrapper,
  nushell,
  path,
  symlinkJoin,
}:
let
  theme = import ./theme.nix { inherit fetchurl; };
in
symlinkJoin {
  inherit (nushell) name meta passthru;
  paths = [ nushell ];
  nativeBuildInputs = [ makeBinaryWrapper ];

  postBuild = ''
    rm "$out/bin/nu"

    mkdir -p "$out/share"
    cp -r --no-preserve=mode ${./config} "$out/share/nushell"

    mkdir -p "$out/share/nushell/autoload"
    ln -sf ${theme} "$out/share/nushell/autoload/${theme.name}"

    substituteInPlace "$out/share/nushell/modules/command-not-found.nu" \
      --replace-fail "@dbPath@" "${path + "/programs.sqlite"}"

    makeBinaryWrapper ${lib.getExe nushell} "$out/bin/nu" \
      --inherit-argv0 \
      --add-flags "--config-home $out/share/nushell"
  '';
}
