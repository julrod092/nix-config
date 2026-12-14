{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.nh.programming;
in {
  config = lib.mkIf (cfg.enable && cfg.languages.python.enable) {
    home.packages = with pkgs.unstable; [
      python3
      uv
      ruff
      basedpyright
      python3Packages.python-lsp-server
    ];
  };
}
