# Host/home builders. Everything that is shared by all machines lives here so
# that flake.nix stays a thin description of inputs and outputs.
{
  inputs,
  self,
  overlaySet,
}: let
  inherit (inputs) nixpkgs home-manager darwin catppuccin sops-nix;

  users = import ./users.nix;

  nixpkgsConfig.allowUnfree = true;

  overlays = [
    inputs.niri.overlays.niri
    overlaySet.unstable-packages
  ];

  # Single place where nixpkgs is configured for every NixOS/darwin host.
  nixpkgsModule = hostPlatform: {
    nixpkgs = {
      inherit overlays hostPlatform;
      config = nixpkgsConfig;
    };
  };

  mkPkgs = system:
    import nixpkgs {
      inherit system overlays;
      config = nixpkgsConfig;
    };

  mkSpecialArgs = hostname: username: {
    inherit inputs hostname;
    userConfig = users.${username};
    nixosModules = "${self}/modules/nixos";
    darwinModules = "${self}/modules/darwin";
    sharedModules = "${self}/modules/shared";
    nhModules = "${self}/modules/home-manager";
  };

  sharedHomeModules = [
    catppuccin.homeModules.catppuccin
    sops-nix.homeManagerModules.sops
  ];

  integratedHomeModule = hostname: username: {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "hm-backup";
      extraSpecialArgs = mkSpecialArgs hostname username;
      sharedModules = sharedHomeModules;
      users.${username} = import ../home/${username}/${hostname};
    };
  };
in {
  inherit users mkPkgs;

  mkNixos = {
    hostname,
    username,
    system ? "x86_64-linux",
  }:
    nixpkgs.lib.nixosSystem {
      specialArgs = mkSpecialArgs hostname username;
      modules = [
        (nixpkgsModule system)
        sops-nix.nixosModules.sops
        home-manager.nixosModules.home-manager
        (integratedHomeModule hostname username)
        ../modules/shared/nix.nix
        ../hosts/${hostname}
      ];
    };

  mkDarwin = {
    hostname,
    username,
    system ? "aarch64-darwin",
  }:
    darwin.lib.darwinSystem {
      specialArgs = mkSpecialArgs hostname username;
      modules = [
        (nixpkgsModule system)
        home-manager.darwinModules.home-manager
        (integratedHomeModule hostname username)
        ../modules/shared/nix.nix
        ../hosts/${hostname}
      ];
    };

  mkHome = {
    system,
    hostname,
    username,
  }:
    home-manager.lib.homeManagerConfiguration {
      pkgs = mkPkgs system;
      extraSpecialArgs =
        mkSpecialArgs hostname username
        // {osConfig = null;};
      modules = sharedHomeModules ++ [../home/${username}/${hostname}];
    };
}
