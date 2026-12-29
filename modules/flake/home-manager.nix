{ lib, mkGnomeLocation, ... }:

{
  # flake-parts doesn't know all outputs — we declare a deferredModule so
  # different files can throw pieces into the same homeModules.<name>
  options.flake.homeModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = { };
  };

  config = {
    flake-file.inputs.home-manager = { ... }: {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake.nixosModules.home-manager =
      {
        inputs,
        username,
        pkgs,
        ...
      }:
      {
        imports = with inputs; [ home-manager.nixosModules.home-manager ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = inputs // {
            inherit inputs username mkGnomeLocation;
            system = pkgs.stdenv.hostPlatform.system;
          };
          backupFileExtension = "hm-bak";
        };
      };
  };
}
