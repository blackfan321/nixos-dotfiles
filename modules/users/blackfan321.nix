{
  flake.nixosModules.blackfan321 =
    {
      inputs,
      self,
      username,
      ...
    }:
    let
      secrets = import "${self}/secrets/password.nix";
    in
    {
      users = {
        extraGroups.wheel.members = [ username ];
        users.${username} = {
          isNormalUser = true;
          description = "Ivan Batrakov";
          inherit (secrets) hashedPassword;

          subUidRanges = [
            {
              startUid = 100000;
              count = 65536;
            }
          ];
          subGidRanges = [
            {
              startGid = 100000;
              count = 65536;
            }
          ];
        };
      };

      home-manager.users.${username} =
        { osConfig, ... }:
        {
          dconf.enable = true;

          xdg.mimeApps.enable = true;

          imports = with inputs.self.homeModules; [
            anki
            apostrophe
            bat
            cli-packages
            commit
            desktop-packages
            direnv
            easyeffects
            express-messenger
            fzf
            gaming-packages
            git
            gnome
            hex
            htop
            jq
            keepassxc
            ktalk
            komikku
            loop-messenger
            mangohud
            nix-update-git
            nvim
            onlyoffice
            opencode
            podman
            prism-launcher
            ptyxis
            remmina
            run0
            shortwave
            sps
            steam
            tealdeer
            uv
            vesktop
            vintage-story
            wfetch
            xdg
            zed
            zen-browser
            zsh
          ];

          home = {
            inherit username;
            homeDirectory = osConfig.users.users.${username}.home;
            stateVersion = "26.05";
          };
        };
    };
}
