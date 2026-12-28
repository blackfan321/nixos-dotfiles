{
  flake.nixosModules.zsh =
    { pkgs, ... }:
    {
      # root's login shell must be in systemPackages
      programs.zsh.enable = true;
      users.defaultUserShell = pkgs.zsh;
    };

  flake.homeModules.zsh =
    { pkgs, config, ... }:
    {
      programs.zsh = {
        enable = true;
        package = pkgs.zsh;

        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        autocd = true;
        defaultKeymap = "emacs";

        # TODO: add theming

        antidote = {
          enable = true;
          package = pkgs.antidote;
          useFriendlyNames = true;
          plugins = [
            "ael-code/zsh-colored-man-pages"
            "urbainvaes/fzf-marks"
            "MichaelAquilina/zsh-auto-notify"
          ];
        };

        history = {
          share = true;
          append = true;
          ignoreSpace = true;
          extended = true;
        };

        shellAliases = {
          wget = "wget2";
          bc = "bc -lq";
          ports = "run0 netstat -tulpn";
        };

        localVariables = {
          PROMPT = "%F{green}%n@%m%f %F{blue}%~%f > ";
        };

        sessionVariables = {
          GROFF_NO_SGR = "1";
          FZF_MARKS_FILE = "${config.xdg.dataHome}/fzf-marks";
        };

        initContent = ''
          # Ctrl+Left/Right: word-wise movement (not bound by default)
          bindkey '^[[1;5C' forward-word
          bindkey '^[[1;5D' backward-word

          # zed-editor-fhs hides /etc/subuid so rootless podman breaks; escape via run0
          # --background= : no privilege tint (same as run0 alias)
          # -D "$PWD"     : keep cwd (-u alone drops you in $HOME)
          if [[ -e /.host-etc/subuid && ! -e /etc/subuid ]]; then
            podman() { command run0 --background= -D "$PWD" -u "$USER" podman "$@"; }
            docker() { command run0 --background= -D "$PWD" -u "$USER" podman "$@"; }
          fi
        '';
      };

      xdg.dataFile."fzf-marks".text = ''
        nixos-dotfiles : ${config.home.homeDirectory}/Projects/Personal/nixos-dotfiles
      '';
    };
}
