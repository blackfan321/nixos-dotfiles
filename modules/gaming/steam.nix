{ config, lib, ... }:

{
  options.steamConfig.apps = lib.mkOption {
    description = "Steam games managed by steam-config-nix";
    type = lib.types.lazyAttrsOf lib.types.raw;
    default = { };
  };

  config = {
    flake-file.inputs = {
      proton-ge = { ... }: {
        url = "github:daluca/proton-ge-overlay";
        inputs.nixpkgs.follows = "nixpkgs";
        inputs.home-manager.follows = "home-manager";
        inputs.flake-parts.follows = "flake-parts";
        inputs.git-hooks.follows = "git-hooks";
        inputs.import-tree.follows = "import-tree";
      };
      steam-config-nix = { ... }: {
        url = "github:different-name/steam-config-nix?ref=v0.6.0";
        inputs.nixpkgs.follows = "nixpkgs";
        inputs.flake-parts.follows = "flake-parts";
      };
    };

    flake.nixosModules.steam =
      { inputs, pkgs, ... }:
      {
        imports = [ inputs.proton-ge.nixosModules.default ];

        programs.steam = {
          enable = true;
          package = pkgs.steam;

          extraCompatPackages = with pkgs; [
            GE-Proton11-18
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
          defaultCompatTool = "GE-Proton11-18";

          apps = config.steamConfig.apps;
        };
      };
  };
}
