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
        run0 = "command run0 --background=";
        ports = "run0 netstat -tulpn";
      };
    };
}
