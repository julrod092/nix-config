{ lib, pkgs, ... }: {
  # Manage kanshi services via Home-manager
  programs.ssh = {
    enable = true;
    matchBlocks = lib.mkIf (!pkgs.stdenv.isDarwin) {
      "jrodriguezrpo.github.com" = {
        hostname = "github.com";
        user = "jrodriguezrpo";
      };
      work = lib.hm.dag.entryBefore ["jrodriguezrpo.github.com"] {
        hostname = "github.com";
        identityFile = "~/.ssh/ncl-ssh";
      };
    };
  };
}
