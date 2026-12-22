{
  # keep-sorted start

  lua-language-server,
  mkShellNoCC,
  nil,
  tack,
  tombi,
  vscode-json-languageserver,
  yaml-language-server,
  zizmor,

  # keep-sorted end
}:
mkShellNoCC {
  name = "NixOS";

  packages = [
    # keep-sorted start

    lua-language-server
    nil
    tack
    tombi
    vscode-json-languageserver
    yaml-language-server
    zizmor

    # keep-sorted end
  ];

  env.TACK_NIX_CONF_TOKENS = 1;

  shellHook = /* bash */ ''
    if [[ ! -f .envrc ]]; then
    cat << 'EOF' > .envrc
    watch_file shell.nix
    use flake
    export NH_FLAKE=''${PWD}
    EOF
    fi
  '';
}
