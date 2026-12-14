{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.nh.programming;
in {
  config = lib.mkIf (cfg.enable && cfg.languages.go.enable) {
    home.packages = with pkgs.unstable; [
      go
      gopls
      gofumpt
      delve
      gosimports
      golangci-lint
    ];
  };
}
