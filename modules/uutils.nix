{
  flake.nixosModules.uutils =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.uutils-coreutils-noprefix ];
    };
}
