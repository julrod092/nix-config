{
  pkgs,
  lib,
  config,
  inputs,
  ...
}: let
  cfg = config.nh.programming;
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
in {
  config = lib.mkIf (cfg.enable && cfg.common.enable) {
    home.packages = with pkgs;
      [
        unstable.intellij-idea
        zulu21
        bash-language-server
        shellcheck
        shfmt
        marksman
        markdownlint-cli
        mdformat
        taplo
        vscode-langservers-extracted
        yaml-language-server
        yamlfmt
        yamllint
        treefmt
        unstable.devenv
        smithy-cli
        unstable.vscode
        unstable.pi-coding-agent
        unstable.opencode
        unstable.kubectl
        unstable.claude-code
      ]
      ++ lib.lists.optionals isDarwin [
        colima
        docker
        docker-compose
        nodejs_24
        unstable.awscli2
      ]
      ++ lib.lists.optionals (!isDarwin) [
        codecrafters-cli
        nodejs_26
      ];

    home.file = {
      # gtk2 is marked broken in nixpkgs 26.11; zulu8 only needs it for GUI support
      "jdks/zulu8".source = pkgs.zulu8.override {gtkSupport = false;};
      "jdks/zulu11".source = pkgs.zulu11.override {gtkSupport = false;};
      "jdks/zulu21".source = pkgs.zulu21;
      ".npmrc".text = "prefix=${config.home.homeDirectory}/.local\n";
    };

    home.sessionPath = ["${config.home.homeDirectory}/.local/bin"];

    home.sessionVariables = {
      JAVA_HOME = "${pkgs.zulu21}";
      # Nix's Node.js installation is immutable, so npm globals belong in the user profile.
      NPM_CONFIG_PREFIX = "${config.home.homeDirectory}/.local";
    };
  };
}
