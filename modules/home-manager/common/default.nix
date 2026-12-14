{
  lib,
  userConfig,
  pkgs,
  ...
}: {
  imports = [
    ../programs/alacritty
    ../programs/bat
    ../programs/btop
    ../programs/fastfetch
    ../programs/git
    ../programs/lazygit
    ../programs/tmux
    ../programs/zsh
    ../programs/packages
    ../programs/zen
    ../programs/gpg
    ../programs/fzf
    ../programs/albert
    ../programming
    ../scripts
    ../services/ssh
  ];

  # Nicely reload system units when changing configs
  systemd.user.startServices = lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) "sd-switch";

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Home-Manager configuration for the user's home environment
  home = {
    username = "${userConfig.name}";
    homeDirectory =
      if pkgs.stdenv.hostPlatform.isDarwin
      then "/Users/${userConfig.name}"
      else "/home/${userConfig.name}";
    sessionVariables = {
      EDITOR = "vim";
    };
  };

  # Catpuccin flavor and accent
  catppuccin = {
    # Ports are enabled individually; keep auto-enrolment off.
    autoEnable = false;
    enable = true;
    flavor = "macchiato";
    accent = "lavender";
  };
}
