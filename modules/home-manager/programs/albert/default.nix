{
  pkgs,
  lib,
  ...
}: let
  # albert 35.2.0 fails with Qt 6.12.1: filetypeicon.cpp uses QFileInfo without
  # including it. Drop this once nixpkgs/upstream fixes it.
  albertPkg = pkgs.albert.overrideAttrs (old: {
    postPatch =
      (old.postPatch or "")
      + ''
        sed -i '1i #include <QFileInfo>' src/icon/filetypeicon.cpp
      '';
  });
in {
  config = lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
    # Albert package
    home.packages = [albertPkg];

    # Source albert configuration from the home-manager store
    xdg.configFile."albert/config".text = ''
      [General]
      showTray=false
      telemetry=false

      [applications]
      enabled=true
      global_handler_enabled=true

      [chromium]
      enabled=true
      fuzzy=false
      global_handler_enabled=false
      trigger=bm

      [system]
      command_lock=loginctl lock-session
      command_logout=$HOME/.local/bin/quit-all-applications
      command_poweroff=systemctl poweroff -i
      command_reboot=systemctl reboot -i
      enabled=true
      logout_enabled=true
      title_logout=Quit All Applications
      title_poweroff=Shutdown
      trigger=sys

      [widgetsboxmodel]
      alwaysOnTop=true
      clearOnHide=true
      displayScrollbar=false
      followCursor=false
      hideOnFocusLoss=true
      historySearch=true
      itemCount=10
      showCentered=true
    '';

    systemd.user.services.albert = {
      Unit = {
        Description = "Albert Launcher";
        After = ["graphical-session.target"];
      };
      Service = {
        ExecStart = "${albertPkg}/bin/albert";
        Restart = "always";
        RestartSec = "0s";
      };
      Install = {
        WantedBy = ["graphical-session.target"];
      };
    };
  };
}
