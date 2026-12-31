{
  description = "NixOS and nix-darwin workstation configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Exact nixpkgs rev that niri-flake locks itself to. Newer nixos-unstable
    # breaks it (libdisplay-info_0_2 removed).
    nixpkgs-niri.url = "github:NixOS/nixpkgs/e72e4f299401a3689d4b3d5fc6496b11db7064eb";
    hardware.url = "github:nixos/nixos-hardware";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser.url = "github:0xc000022070/zen-browser-flake";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    # Official Noctalia plugins, pinned through flake.lock (no flake.nix upstream).
    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs-niri";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    arctis-sound-manager = {
      url = "github:loteran/Arctis-Sound-Manager?dir=nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    herdr = {
      url = "github:ogulcancelik/herdr";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
    homebrew-core = {
      url = "github:homebrew/homebrew-core";
      flake = false;
    };
    homebrew-cask = {
      url = "github:homebrew/homebrew-cask";
      flake = false;
    };

    nixvim.url = "github:nix-community/nixvim/nixos-26.11";

    spacemacs = {
      url = "github:syl20bnr/spacemacs/a34310ecbbb85fa9a125caee8fba227af1f94fcf";
      flake = false;
    };
  };

  outputs = {self, ...} @ inputs: let
    overlaySet = import ./overlays {inherit inputs;};
    mylib = import ./lib {inherit inputs self overlaySet;};
  in
    {
      nixosConfigurations.nix-desktop = mylib.mkNixos {
        hostname = "nix-desktop";
        username = "julrod";
      };

      darwinConfigurations.nix-mac = mylib.mkDarwin {
        hostname = "nix-mac";
        username = "julian";
      };

      homeConfigurations = {
        "julrod@nix-desktop" = mylib.mkHome {
          system = "x86_64-linux";
          hostname = "nix-desktop";
          username = "julrod";
        };
        "julian@nix-mac" = mylib.mkHome {
          system = "aarch64-darwin";
          hostname = "nix-mac";
          username = "julian";
        };
      };

      overlays = overlaySet;
    }
    // import ./flake {inherit inputs self mylib;};
}
