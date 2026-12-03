# Spacemacs, pinned through the `spacemacs` flake input. Nix provides Emacs, the
# native vterm module and the external tools; Spacemacs installs and manages
# every other Lisp package itself. Language servers and toolchains come from the
# global language modules (../languages) and from direnv/devenv per project.
{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: let
  cfg = config.nh.programming;
  emacsPackage =
    if pkgs.stdenv.hostPlatform.isLinux
    then pkgs.emacs-pgtk
    else pkgs.emacs;
  alejandraStdin = pkgs.writeShellScriptBin "alejandra-stdin" ''
    exec ${lib.getExe pkgs.alejandra} --quiet - "$@"
  '';
  configDir = "${config.home.homeDirectory}/.nix-config/modules/home-manager/programming/editors/emacs/spacemacs.d";
in {
  config = lib.mkIf (cfg.enable && cfg.editors.emacs.enable) {
    programs.emacs = {
      enable = true;
      package = emacsPackage;
      # vterm's Lisp and native module must come from the same build.
      extraPackages = epkgs: [epkgs.vterm];
    };

    home.packages = [
      alejandraStdin
      pkgs.pandoc
      pkgs.typescript-language-server
    ];

    home.sessionVariables.SPACEMACS_SHELL = lib.getExe pkgs.zsh;

    # Spacemacs needs a writable checkout (it builds packages from its own
    # files), so the pinned source is copied, not linked. Existing files such
    # as elpa/, .cache/, private/ and custom.el are never removed.
    home.activation.installSpacemacs = lib.hm.dag.entryAfter ["writeBoundary"] ''
      stamp="$HOME/.emacs.d/.nix-spacemacs-source"
      if [ "$(cat "$stamp" 2>/dev/null)" != "${inputs.spacemacs}" ]; then
        run mkdir -p "$HOME/.emacs.d"
        run ${pkgs.rsync}/bin/rsync -rlt --chmod=Du+rwx,Fu+rw "${inputs.spacemacs}/" "$HOME/.emacs.d/"
        run sh -c 'printf %s "$1" > "$2"' _ "${inputs.spacemacs}" "$stamp"
      fi
    '';

    home.file = {
      # Live-editable configuration (init.el and private layers).
      ".spacemacs.d".source = config.lib.file.mkOutOfStoreSymlink configDir;
      ".emacs.d/markdown-mermaid-header.html".text = ''
        <script type="module">
          import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11.4.1/dist/mermaid.esm.min.mjs";
          const dark = window.matchMedia("(prefers-color-scheme: dark)").matches;
          mermaid.initialize({startOnLoad: false, theme: dark ? "dark" : "default"});
          await mermaid.run({querySelector: "pre.mermaid"});
        </script>
      '';
    };
  };
}
