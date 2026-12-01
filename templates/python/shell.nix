{
  # keep-sorted start

  mkShellNoCC,
  python3,

  # keep-sorted end
}:
mkShellNoCC {
  name = "python3";
  strictDeps = true;

  packages = [ ];

  nativeBuildInputs = [
    (python3.withPackages (_: builtins.attrValues { }))
  ];
}
