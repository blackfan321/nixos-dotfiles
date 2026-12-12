{
  flake.nixosModules.ntsync =
    { ... }:
    {
      boot.kernelModules = [ "ntsync" ];
    };
}
