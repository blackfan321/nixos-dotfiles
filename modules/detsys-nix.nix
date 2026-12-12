{
  flake.nixosModules.detsys-nix =
    {
      inputs,
      pkgs,
      lib,
      ...
    }:
    {
      nix = {
        package = inputs.detsys-nix.packages.${pkgs.stdenv.hostPlatform.system}.default;

        settings = {
          trusted-users = [ "@wheel" ];
          warn-dirty = false;
          nix-path = [ "nixpkgs=flake:nixpkgs" ];
          use-xdg-base-directories = true;
          experimental-features = [
            "cgroups"
            "flakes" # not needed by detsys nix (on by default), kept for nixd
          ];
          use-cgroups = true;
          # detsys-only features
          eval-cores = 0;
          lazy-trees = true;
        };
      };

      # detsys nix daemon defaults
      systemd.services.nix-daemon.serviceConfig = {
        LimitNOFILE = lib.mkOverride 75 1048576;
        LimitSTACK = lib.mkOverride 75 "64M";
        TasksMax = lib.mkOverride 75 1048576;
      };
    };
}
