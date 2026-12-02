{
  security.nix-secrets.defaultRecipients = [ "ghost" ];

  secrets = {
    "mimikyu/password".neededForUsers = true;
    ssh-key = { };
  };
}
