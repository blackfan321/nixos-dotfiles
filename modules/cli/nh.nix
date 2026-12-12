{
  flake.nixosModules.nh =
    {
      config,
      pkgs,
      username,
      ...
    }:
    {
      programs.nh = {
        enable = true;
        package = pkgs.nh;
        flake = "${config.users.users.${username}.home}/Projects/Personal/nixos-dotfiles";

        clean = {
          enable = true;
          dates = "*-*-1/3 22:00";
          extraArgs = "--keep-since 7d --optimise";
        };
      };
    };
}
