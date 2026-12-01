{
  # keep-sorted start

  mkShellNoCC,
  nil,
  tack,
  tinymist,
  typst,
  websocat,

  # keep-sorted end
}:
mkShellNoCC {
  name = "typst";
  strictDeps = true;

  packages = [
    # keep-sorted start

    nil
    tack
    tinymist
    websocat

    # keep-sorted end
  ];

  nativeBuildInputs = [
    (typst.withPackages (_: builtins.attrValues { }))
  ];
}
