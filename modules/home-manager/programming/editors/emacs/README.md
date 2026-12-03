# Emacs (Spacemacs)

- `default.nix` installs Emacs (plus the native `vterm` module), copies the Spacemacs
  revision pinned by the `spacemacs` flake input into `~/.emacs.d` and links `spacemacs.d/` to `~/.spacemacs.d`.
- `spacemacs.d/init.el` is the Spacemacs dotfile. Layers cover Scala, Rust, Go,
  Python and Nix with LSP; Spacemacs installs and updates all Lisp packages.
- Language servers and toolchains are global (`../../languages`). For another
  version in one project, use `devenv`; `envrc` loads it in Emacs.

Update Spacemacs: change the revision in `flake.nix`, run `nix flake lock`, then
switch. First use after a switch needs network access to install packages.
Migrating from the old setup: move `~/.emacs.d` aside (for example to
`~/.emacs.d.old`) before the first switch.
