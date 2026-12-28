{
  flake.homeModules.bat =
    { pkgs, ... }:
    {
      programs.bat = {
        enable = true;
        package = pkgs.bat;

        config = {
          theme = "OneHalfDark";
        };
      };
    };
}
