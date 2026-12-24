let
  julrod = {
    avatar = ../files/avatar;
    wallpaper = ../files/wallpaper.jpg;
    email = "jrodriguezrpo@pm.me";
    fullName = "Julian Rodriguez";
    gitKey = "BB07BC58D5058FD9";
    name = "julrod";
  };
in {
  inherit julrod;
  julian = {
    inherit (julrod) avatar fullName;
    email = "jandresrodriguez@nclcorp.com";
    gitKey = "";
    name = "julian";
  };
}
