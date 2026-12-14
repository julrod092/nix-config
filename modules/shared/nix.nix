# Nix daemon settings shared by NixOS and nix-darwin hosts.
{
  inputs,
  lib,
  config,
  userConfig,
  ...
}: {
  nix = {
    # Register flake inputs so `nix run nixpkgs#foo` reuses the pinned revision.
    registry = lib.mapAttrs (_: flake: {inherit flake;}) (
      lib.filterAttrs (_: lib.isType "flake") inputs
    );

    # Keep legacy `nix-shell -p` working with the flake inputs.
    nixPath = [
      "/etc/nix/path"
      "nixpkgs=flake:nixpkgs"
    ];

    optimise.automatic = true;

    settings = {
      experimental-features = ["nix-command" "flakes" "pipe-operators"];
      trusted-users = ["root" userConfig.name];
      max-jobs = "auto";
      http-connections = 50;
      connect-timeout = 5;
      warn-dirty = false;

      # niri.cachix.org hosts prebuilt niri-flake packages (x86_64-linux only).
      substituters = ["https://nix-community.cachix.org" "https://niri.cachix.org"];
      trusted-substituters = ["https://nix-community.cachix.org" "https://niri.cachix.org"];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "niri.cachix.org-1:Wv0OmO7PsuocRKzfDoJ3mulSl7Z6oezYhGhR+3W2964="
      ];
    };
  };

  environment.etc =
    lib.mapAttrs' (name: value: {
      name = "nix/path/${name}";
      value.source = value.flake;
    })
    config.nix.registry;
}
