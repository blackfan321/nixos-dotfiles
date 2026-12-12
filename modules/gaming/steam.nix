{ config, lib, ... }:

{
  options.steamConfig.apps = lib.mkOption {
    description = "Steam games managed by steam-config-nix";
    type = lib.types.lazyAttrsOf lib.types.raw;
    default = { };
  };

  config = {
    flake.nixosModules.steam =
      { inputs, pkgs, ... }:
      {
        imports = [ inputs.proton-ge.nixosModules.default ];

        programs.steam = {
          enable = true;
          package = pkgs.steam;

          extraCompatPackages = with pkgs; [
            GE-Proton11-17
          ];

          protontricks = {
            enable = true;
            package = pkgs.protontricks;
          };
        };
      };

    flake.homeModules.steam =
      {
        inputs,
        system,
        ...
      }:
      {
        imports = [ inputs.steam-config-nix.homeModules.default ];

        home.packages = [ inputs.self.packages.${system}.hdr-hook ];

        programs.steam.config = {
          enable = true;
          onSteamRunning = "close";
          defaultCompatTool = "GE-Proton11-17";

          apps = config.steamConfig.apps;
        };
      };
  };
}
