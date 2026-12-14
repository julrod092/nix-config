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

  nixpkgs.overlays = [
    inputs.niri.overlays.niri
  ];

  # Enable Niri
  programs.niri = {
    enable = true;
    # niri-flake's own packages assert on libdisplay-info_0_2, removed from nixpkgs 26.11
    package = pkgs.niri;
  };

  # Enable Xwayland
  environment.systemPackages = with pkgs; [
    xwayland-satellite-stable
  ];
}
