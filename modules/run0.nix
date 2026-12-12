{
  flake.nixosModules.run0 =
    { ... }:
    {
      security.run0 = {
        enable = true;
        persistentAuth.enable = true;
        wheelNeedsPassword = true;
      };
    };

  flake.homeModules.run0 =
    { ... }:
    {
      programs.zsh.shellAliases = {
        # remove stupid red background
        run0 = "command run0 --background=";
      };
    };
}
