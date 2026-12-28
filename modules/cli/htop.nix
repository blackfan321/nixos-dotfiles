{
  flake.homeModules.htop =
    { pkgs, ... }:
    {
      programs.htop = {
        enable = true;
        package = pkgs.htop;
      };

      xdg.desktopEntries.htop = {
        name = "htop";
        noDisplay = true;
      };
    };
}
