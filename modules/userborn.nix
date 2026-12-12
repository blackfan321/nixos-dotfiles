{
  flake.nixosModules.userborn =
    { pkgs, ... }:
    {
      services.userborn = {
        enable = true;
        package = pkgs.userborn;
      };
    };
}
