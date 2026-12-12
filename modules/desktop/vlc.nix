{
  flake.nixosModules.vlc =
    { pkgs, ... }:
    {
      programs.vlc = {
        enable = true;
        package = pkgs.vlc;
      };
    };
}
