{
  flake.nixosModules.openvpn =
    { pkgs, ... }:
    {
      networking.networkmanager.plugins = [ pkgs.networkmanager-openvpn ];
    };
}
