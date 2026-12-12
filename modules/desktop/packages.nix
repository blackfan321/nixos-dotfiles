{
  flake.homeModules.desktop-packages =
    {
      pkgs,
      inputs,
      system,
      ...
    }:
    {
      home.packages =
        with pkgs;
        [
          qbittorrent
          pinta
          telegram-desktop
        ]
        ++ [
          inputs.express-messenger.packages.${system}.express
          inputs.loop-messenger.packages.${system}.loop-desktop
          inputs.ktalk.packages.${system}.ktalk
          inputs.radar.packages.${system}.default
        ];
    };
}
