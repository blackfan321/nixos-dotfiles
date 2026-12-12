{
  flake.homeModules.gnome =
    { ... }:
    {
      dconf.settings."org/gnome/desktop/interface" = {
        clock-show-seconds = true;
        clock-show-weekday = true;
        clock-show-date = true;
        clock-format = "24h";
        cursor-theme = "Adwaita";
        icon-theme = "MoreWaita";
        font-name = "Adwaita Sans 11";
        document-font-name = "Adwaita Sans 12";
        monospace-font-name = "Adwaita Mono 11";
      };
    };
}
