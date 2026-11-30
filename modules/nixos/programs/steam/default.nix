{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    mangohud
    protonup-qt
    protonup-ng
    unstable.lutris
    unstable.heroic
  ];

  programs = {
    gamemode.enable = true;
    steam = {
      enable = true;
      gamescopeSession.enable = true;
    };

    appimage = {
      enable = true;
      binfmt = true;
      package = pkgs.unstable.appimage-run.override {
        extraPkgs = pkgs: [
          pkgs.bubblewrap
        ];
      };
    };
  };
}
