{
  flake.homeModules.desktop-packages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        qbittorrent
        pinta
        telegram-desktop
      ];
    };
}
