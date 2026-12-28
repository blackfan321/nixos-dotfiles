{
  flake.nixosModules.networking =
    { pkgs, username, ... }:
    {
      networking = {
        networkmanager = {
          enable = true;
          package = pkgs.networkmanager;
        };
        # encrypted using git-crypt
        # hosts = import "${self}/secrets/networking-hosts.nix";
      };

      users.extraGroups.networkmanager.members = [ username ];
    };
}
