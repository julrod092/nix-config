# Declarative Homebrew via nix-homebrew (installs and pins brew itself) plus the
# nix-darwin `homebrew` module (installs the declared brews/casks/masApps).
#
# Policy: install with nixpkgs first (modules/home-manager/programs/packages).
# Only add a cask here when nixpkgs has no darwin build of the application.
{
  config,
  inputs,
  userConfig,
  ...
}: {
  imports = [inputs.nix-homebrew.darwinModules.nix-homebrew];

  nix-homebrew = {
    enable = true;
    user = userConfig.name;
    # Taps are pinned in flake.lock and cannot be modified with `brew tap`.
    mutableTaps = false;
    taps = {
      "homebrew/homebrew-core" = inputs.homebrew-core;
      "homebrew/homebrew-cask" = inputs.homebrew-cask;
    };
  };

  homebrew = {
    enable = true;
    taps = builtins.attrNames config.nix-homebrew.taps;

    onActivation = {
      # Updates happen through `nix flake update`, never implicitly.
      autoUpdate = false;
      upgrade = false;
      # "none" until the declared set is reviewed; then "uninstall" or "zap".
      cleanup = "none";
    };

    brews = [];
    casks = [];
    masApps = {};
  };
}
