.PHONY: help format format-check flake-update flake-check build-linux build-mac switch-mac switch-linux lint secret-check test

help:
	@printf '%s\n' \
		"Available targets:" \
		"  format         - Format Nix sources" \
		"  format-check   - Check Nix source formatting" \
		"  flake-update   - Update workstation flake inputs" \
		"  flake-check    - Evaluate workstation flake checks" \
		"  build-linux    - Build Linux workstation checks" \
		"  build-mac      - Build the macOS system and home checks" \
		"  switch-mac     - Activate the nix-mac configuration (nh)" \
		"  switch-linux   - Activate the nix-desktop configuration (nh)" \
		"  lint           - Check shell scripts" \
		"     - Check Emacs package ownership and migration" \
		"  secret-check   - Enforce encrypted payload boundaries" \

format:
	@alejandra .

format-check:
	@alejandra --check .

flake-update:
	@nix flake update

flake-check:
	@nix flake check --no-build --all-systems path:.

build-linux:
	@nix build path:.#checks.x86_64-linux.nix-desktop path:.#checks.x86_64-linux.home-julrod --no-link

build-mac:
	@nix build path:.#checks.aarch64-darwin.nix-mac path:.#checks.aarch64-darwin.home-julian --no-link

switch-mac:
	@nh darwin switch --hostname nix-mac .

switch-linux:
	@nh os switch --hostname nix-desktop .

lint:
	@shellcheck scripts/check-secret-hygiene  modules/home-manager/scripts/bin/*

secret-check:
	@./scripts/check-secret-hygiene
	@gitleaks dir --redact --no-banner --verbose .
	@gitleaks git --redact --no-banner --verbose .
