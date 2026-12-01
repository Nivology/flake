{ osConfig, config, ... }: {
  files.".ssh/id_ed25519".source = osConfig.sops.secrets."${config.user}/ssh_key".path;

  files.".ssh/config" = {
    inherit (osConfig.services.openssh) enable;

    text = /* ssh_config */ ''
      Host *
        AddKeysToAgent yes
        IdentitiesOnly yes
        IdentityFile ~/.ssh/id_ed25519

      Host kindle
        HostName 192.168.0.202
        SetEnv TERM=linux
    '';
  };
}
