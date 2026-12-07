{ pkgs, lib, ... }: {
  xdg.config.files."neomutt/mailcap".text = /* bash */ ''
    text/html; ${lib.getExe pkgs.w3m-batch} -I %{charset} -T text/html -cols ''${COLUMNS} -dump; copiousoutput
  '';
}
