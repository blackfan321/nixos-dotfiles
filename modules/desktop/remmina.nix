{
  flake.homeModules.remmina =
    { pkgs, ... }:
    {
      services.remmina = {
        enable = true;
        package = pkgs.remmina;

        systemdService.enable = false;
        addRdpMimeTypeAssoc = true;
      };
    };
}
