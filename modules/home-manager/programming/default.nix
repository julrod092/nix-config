{lib, ...}: {
  imports = [
    ./common.nix
    ./editors/emacs
    ./editors/neovim
    ./languages/nix.nix
    ./languages/scala.nix
    ./languages/rust.nix
    ./languages/go.nix
    ./languages/python.nix
  ];

  options.nh.programming = {
    enable = lib.mkEnableOption "programming environment";

    common.enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to install common programming tools.";
    };

    editors = {
      emacs.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to enable Emacs.";
      };
      neovim.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to enable Neovim.";
      };
    };

    languages = {
      nix.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to install Nix development tools.";
      };
      scala.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to install Scala development tools.";
      };
      rust.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to install Rust development tools.";
      };
      go.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to install Go development tools.";
      };
      python.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Whether to install Python development tools.";
      };
    };
  };
}
