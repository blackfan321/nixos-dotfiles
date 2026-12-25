{
  flake.nixosModules.xone =
    { ... }:
    {
      hardware.xone.enable = true;
    };
}
