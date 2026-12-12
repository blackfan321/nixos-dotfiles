{
  flake.nixosModules.xone =
    { ... }:
    {
      # cooler driver for XBOX controllers
      hardware.xone.enable = true;
    };
}
