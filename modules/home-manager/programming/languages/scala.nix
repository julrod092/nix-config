{
  pkgs,
  lib,
  config,
  ...
}: let
  cfg = config.nh.programming;
in {
  config = lib.mkIf (cfg.enable && cfg.languages.scala.enable) {
    home.packages = with pkgs.unstable; [
      (sbt.override {jre = pkgs.zulu21;})
      scala-cli
      metals
      scalafmt
    ];
  };
}
