{
  flake.nixosModules.gnome =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        # amberol
        collision
        gradia
        impression
        keypunch
        resources
        warp
      ];
    };
}
