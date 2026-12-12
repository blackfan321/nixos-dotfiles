{
  flake.homeModules.gaming-packages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        protonplus
      ];
    };
}
