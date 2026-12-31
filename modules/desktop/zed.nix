{
  flake.homeModules.zed =
    { pkgs, ... }:
    {
      programs.zed-editor = {
        enable = true;
        package = pkgs.zed-editor-fhs;
        mutableUserSettings = true;

        extraPackages = with pkgs; [
          nixd
          just-lsp
          nixfmt-rs
          taplo
          just
          treefmt
        ];

        extensions = [
          "nix"
          "toml"
          "csv"
          "just"
        ];

        userSettings = {
          proxy = "http://localhost:2080";

          cli_default_open_behavior = "new_window";
          restore_on_startup = "empty_tab";

          tab_size = 2;
          format_on_save = "off";

          ui_font_size = 16;
          buffer_font_size = 15;
          icon_theme = "Zed (Default)";

          file_scan_exclusions = [
            "**/.git"
            "**/.jj"
            "**/CVS"
            "**/.classpath"
            "**/.settings"
            "**/.pre-commit-config.yaml"
            "**/nix/store/**"
            "**/result"
            "**/result-*"
          ];

          theme = {
            mode = "dark";
            light = "One Light";
            dark = "One Dark";
          };

          terminal = {
            shell = "system";
          };

          project_panel = {
            dock = "left";
          };

          outline_panel = {
            button = false;
            dock = "left";
          };

          collaboration_panel = {
            button = false;
            dock = "left";
          };

          git_panel = {
            dock = "left";
          };

          agent = {
            dock = "right";
            play_sound_when_agent_done = "always";
          };

          agent_servers = {
            opencode = {
              type = "registry";
              default_config_options = {
                model = "opencode/deepseek-v4.1-flash-free";
              };
            };
          };
        };
      };

      xdg.mimeApps.defaultApplications = {
        "text/plain" = "dev.zed.Zed.desktop";
        "application/json" = "dev.zed.Zed.desktop";
        "application/yaml" = "dev.zed.Zed.desktop";
        "application/x-yaml" = "dev.zed.Zed.desktop";
      };
    };
}
