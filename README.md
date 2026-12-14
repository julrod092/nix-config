# NixOS and nix-darwin Configurations for My Machines

---
**Note:** This Repository is based on [AlexNabokikh - nix-config](https://github.com/AlexNabokikh/nix-config). Go there first and take a look as it is the based structure of this 
---

## Structure

- `flake.nix`: inputs plus a thin `outputs` that calls the builders in `lib/`
- `lib/`: `mkNixos`, `mkDarwin`, `mkHome` builders and the `users.nix` records
- `flake/`: per-system outputs (formatter, checks, apps, CI dev shell)
- `hosts/<host>/`: per-machine configuration (hardware, disko, secrets, role selection)
- `home/<user>/<host>/`: Home Manager entry point for each user/machine pair
- `modules/`: reusable modules
  - `shared/`: Nix daemon settings used by NixOS and nix-darwin (registry, caches, `trusted-users`)
  - `nixos/`, `darwin/`: platform modules (`roles/`, `services/`, `programs/`, `desktop/`)
  - `darwin/homebrew/`: declarative Homebrew (nix-homebrew); casks only for apps missing from nixpkgs
  - `home-manager/`: user-space modules, enabled through the `nh.*` options
- `overlays/`: `pkgs.unstable` (nixos-unstable set)
- `files/`: wallpaper and avatar

### Day to day

```sh
make switch-mac      # nh darwin switch
make switch-linux    # nh os switch
make flake-check     # evaluate every system
make format          # alejandra
```

Language toolchains (Go, Rust, Scala, Python, Nix tools) are installed globally from
`nixos-unstable` by `modules/home-manager/programming/languages/`. For a project that
needs a different version, use `devenv` (installed globally) with `direnv`.

### Key Inputs

- **nixpkgs**: Points to the `nixos-26.05` channel, providing stable NixOS packages
- **nixpkgs-stable**: Points to the `nixos-unstable` channel for access to the latest packages
- **home-manager**: Manages user-specific configurations, following the `nixpkgs` input (release-26.05)
- **hardware**: Optimizes settings for different hardware configurations
- **catppuccin**: Provides global Catppuccin theme integration
- **darwin**: Enables nix-darwin for macOS system configuration
