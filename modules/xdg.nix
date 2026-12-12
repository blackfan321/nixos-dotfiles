{
  flake.homeModules.xdg =
    { config, lib, ... }:
    {
      xdg = {
        enable = true;
        userDirs = {
          enable = true;
          createDirectories = true;

          # don't create useless directories
          desktop = null;
          publicShare = null;
          templates = null;
        };

        # hide useless desktop shortcuts
        desktopEntries =
          lib.genAttrs
            [
              "btop"
              "htop"
              "nvim"
              "vim"
            ]
            (name: {
              inherit name;
              noDisplay = true;
            });

        configFile."npm/npmrc".text = ''
          prefix=${config.xdg.dataHome}/npm
          cache=${config.xdg.cacheHome}/npm
          init-module=${config.xdg.configHome}/npm/config/npm-init.js
          logs-dir=${config.xdg.stateHome}/npm/logs
        '';

        dataFile."fzf-marks".text = ''
          nixos-dotfiles : ${config.home.homeDirectory}/Projects/Personal/nixos-dotfiles
        '';
      };

      # keep $HOME clean: force XDG Base Directory paths for some stubborn apps
      home.sessionVariables = {
        RENPY_PATH_TO_SAVES = "${config.xdg.dataHome}/renpy";
        RENPY_MULTIPERSISTENT = "${config.xdg.dataHome}/renpy_shared";

        CARGO_HOME = "${config.xdg.dataHome}/cargo";

        NPM_CONFIG_USERCONFIG = "${config.xdg.configHome}/npm/npmrc";

        REDISCLI_HISTFILE = "${config.xdg.dataHome}/redis/rediscli_history";
        REDISCLI_RCFILE = "${config.xdg.configHome}/redis/redisclirc";

        PULSE_COOKIE = "${config.xdg.configHome}/pulse/cookie";
      };
    };
}
