# Per-system outputs: formatter, checks, apps and the CI dev shell.
{
  inputs,
  self,
  mylib,
}: let
  inherit (inputs.nixpkgs) lib;
  supportedSystems = ["x86_64-linux" "aarch64-darwin"];
  forAllSystems = f: lib.genAttrs supportedSystems (system: f (mylib.mkPkgs system));
in {
  formatter = forAllSystems (pkgs: pkgs.alejandra);

  checks = {
    x86_64-linux = {
      nix-desktop = self.nixosConfigurations.nix-desktop.config.system.build.toplevel;
      home-julrod = self.homeConfigurations."julrod@nix-desktop".activationPackage;
    };
    aarch64-darwin = {
      nix-mac = self.darwinConfigurations.nix-mac.system;
      home-julian = self.homeConfigurations."julian@nix-mac".activationPackage;
    };
  };

  apps = forAllSystems (pkgs: {
    gitleaks = {
      type = "app";
      program = "${pkgs.gitleaks}/bin/gitleaks";
      meta.description = "Scan workstation configuration for plaintext secrets";
    };
  });

  # Language toolchains are installed globally (modules/home-manager/programming)
  # and per-project versions come from devenv, so the only shell here is for CI.
  devShells = forAllSystems (pkgs: {
    ci = pkgs.mkShell {
      packages = [pkgs.alejandra pkgs.gitleaks pkgs.jq pkgs.shellcheck];
    };
  });
}
