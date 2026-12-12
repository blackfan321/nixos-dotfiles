{
  flake.nixosModules.gnome =
    { pkgs, ... }:
    {
      services = {
        desktopManager.gnome.enable = true;
        gnome = {
          core-apps.enable = true;
          core-developer-tools.enable = false;
          games.enable = false;
        };
      };

      environment.sessionVariables.QT_QPA_PLATFORMTHEME = "xdgdesktopportal";

      environment.gnome.excludePackages = with pkgs; [
        epiphany
        decibels
        gnome-connections
        gnome-console
        gnome-maps
        gnome-system-monitor
        gnome-text-editor
        gnome-contacts
        gnome-tour
        gnome-user-docs
        gnome-music
        showtime
        snapshot
        yelp
      ];
    };
}
