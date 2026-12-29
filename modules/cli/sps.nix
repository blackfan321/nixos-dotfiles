let
  steamPlatformStatsConfig = {
    fzf.default_platform = "linux";

    game_override = {
      "4294490" = {
        custom_name = "KOTAMON";
      };
      "22490" = {
        custom_name = "Fallout: New Vegas";
      };
      "31280" = {
        custom_name = "Poken Night at the Inventory";
      };
    };
  };
in
{
  flake-file.inputs.steam-platform-stats = {
    url = "github:blackfan321/steam-platform-stats?ref=main";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-parts.follows = "flake-parts";
    inputs.git-hooks.follows = "git-hooks";
  };

  flake.homeModules.sps =
    {
      inputs,
      system,
      pkgs,
      ...
    }:
    {
      home.packages = [
        inputs.steam-platform-stats.packages.${system}.steam-platform-stats
      ];

      xdg.configFile."steam-platform-stats/config.toml".source =
        (pkgs.formats.toml { }).generate "config.toml"
          steamPlatformStatsConfig;
    };
}
