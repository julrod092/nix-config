{ lib, pkgs, ... }: {
  # Manage kanshi services via Home-manager
  programs.ssh = {
    enable = true;
    matchBlocks = lib.mkIf (pkgs.stdenv.isDarwin) {
      "jrodriguezrpo.github.com" = {
        hostname = "github.com";
        user = "jrodriguezrpo";
      };
      "julrod092.github.com" = {
        hostname = "github.com";
        user = "julrod092";
      };
      work = lib.hm.dag.entryBefore ["jrodriguezrpo.github.com"] {
        hostname = "github.com";
        identityFile = "~/.ssh/ncl-ssh";
      };
      personal = lib.hm.dag.entryBefore ["julrod092.github.com"] {
        hostname = "github.com";
        identityFile = "~/.ssh/id_ed25519";
      };
    };
  };
}
