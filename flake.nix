{
  description = "NixOS and nix-darwin workstation configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    hardware.url = "github:nixos/nixos-hardware";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin = {
      url = "github:catppuccin/nix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser.url = "github:0xc000022070/zen-browser-flake";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell/legacy-v4";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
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

    # Pinned nixpkgs revision that provides the Node.js 24 used on macOS.
    nixpkgs-nodejs24.url = "github:nixos/nixpkgs/5d5288fa1b2665243a1fd5dd99703077d25d4218";

    nixvim.url = "github:nix-community/nixvim/nixos-26.05";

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
