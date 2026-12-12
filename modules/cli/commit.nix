{
  flake.homeModules.commit =
    { lib, pkgs, ... }:
    {
      home.packages = [ pkgs.commit ];

      programs.git.settings.core.editor = "re.sonny.Commit";

      xdg.configFile."git/config" = {
        force = true;
        text = lib.mkAfter ''

          [re.sonny.Commit]
          	title-length-hint = 50
          	body-length-wrap = 72
          	auto-capitalize-title = false
        '';
      };
    };
}
