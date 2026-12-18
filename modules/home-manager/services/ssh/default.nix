{
  lib,
  pkgs,
  ...
}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = lib.mkIf (pkgs.stdenv.hostPlatform.isDarwin) {
      "github.com" = {
        user = "git";
        identityFile = "~/.ssh/personal-ssh";
        identitiesOnly = true;
        addKeysToAgent = "yes";
      };
    };
  };
}
