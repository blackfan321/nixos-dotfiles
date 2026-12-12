{
  flake.homeModules.gnome =
    { mkGnomeLocation, ... }:
    let
      belgorodLocation = mkGnomeLocation {
        name = "Belgorod";
        lat = 0.8830565625;
        lng = 0.638568455;
      };

      weatherLocations = [ belgorodLocation ];
    in
    {
      dconf.settings = {
        "org/gnome/Weather".locations = weatherLocations;

        "org/gnome/shell/weather" = {
          automatic-location = false;
          locations = weatherLocations;
        };
      };
    };
}
