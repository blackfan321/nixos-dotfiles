{ lib, mkGnomeLocation, ... }:

{
  # flake-parts знает не все output'ы — объявляем deferredModule, чтобы
  # разные файлы могли докидывать куски в один homeModules.<имя>
  options.flake.homeModules = lib.mkOption {
    type = lib.types.lazyAttrsOf lib.types.deferredModule;
    default = { };
  };

  config = {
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

    flake-file.inputs.home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
}
