{
  lib,
  pkgs,
  userConfig,
  ...
}: let
  users = import ../../../../lib/users.nix;

  # Identity + SSH key pairs, selected per repo location (darwin only).
  personal = {
    user.email = users.julrod.email;
    core.sshCommand = "ssh -i ~/.ssh/personal-ssh -o IdentitiesOnly=yes";
  };
  work = {
    user.email = users.julian.email;
    core.sshCommand = "ssh -F /dev/null -i ~/.ssh/ncl-github-com -o IdentitiesOnly=yes -o AddKeysToAgent=yes";
  };
in {
  # Install git via home-manager module

  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = userConfig.fullName;
          email = userConfig.email;
        };
        pull.rebase = "true";
      };
      includes = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin [
        {
          condition = "gitdir:~/workspace/repositories/work/";
          contents = work;
        }
        {
          condition = "gitdir:~/workspace/repositories/personal/";
          contents = personal;
        }
        {
          condition = "gitdir:~/.nix-config/";
          contents = personal;
        }
      ];
      signing = lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
        key = userConfig.gitKey;
        signByDefault = true;
      };
      ignores = [
        # Devenv
        ".devenv*"
        "devenv.local.nix"
        "devenv*"

        # direnv
        ".direnv"

        #env
        ".envrc"

        # Local configs
        "local*"

        # Scala metals
        "sbt-launch.jar"
        "project/project/"
        ".bloop/"

        # Misc
        ".codegraph/"
        ".claude/"
      ];
    };

    gh = {
      enable = true;
      gitCredentialHelper.enable = true;
      settings.git_protocol = "ssh";
    };

    delta = {
      enable = true;
      options = {
        keep-plus-minus-markers = true;
        light = false;
        line-numbers = true;
        navigate = true;
        width = 280;
      };
    };
  };

  # Enable catppuccin theming for git delta
  catppuccin.delta.enable = true;
}
