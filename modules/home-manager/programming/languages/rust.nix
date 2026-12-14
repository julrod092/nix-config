{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.nh.programming;
in {
  config = lib.mkIf (cfg.enable && cfg.languages.rust.enable) {
    home.packages = with pkgs.unstable; [
      rustc
      cargo
      clippy
      rustfmt
      rust-analyzer
    ];
  };
}
