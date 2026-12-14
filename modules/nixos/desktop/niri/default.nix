{
  inputs,
  nixosModules,
  pkgs,
  ...
}: {
  imports = [
    inputs.niri.nixosModules.niri
    "${nixosModules}/desktop/wayland-common"
  ];

  # Enable Niri
  programs.niri = {
    enable = true;
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
  };

  # Enable Xwayland
  environment.systemPackages = [
    inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.xwayland-satellite-unstable
  ];
}
