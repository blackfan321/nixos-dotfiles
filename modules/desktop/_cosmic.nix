{
  flake.nixosModules.cosmic =
    { pkgs, lib, ... }:
    {
      services = {
        desktopManager.cosmic = {
          enable = true;
          xwayland.enable = true;
        };
        displayManager.cosmic-greeter = {
          enable = true;
          package = pkgs.cosmic-greeter;
        };

        pipewire = {
          enable = true;
          alsa.enable = true;
          pulse.enable = true;
        };

        system76-scheduler.enable = lib.mkForce false;
      };
    };
}
