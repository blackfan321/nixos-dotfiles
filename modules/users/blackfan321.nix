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
            express-messenger
            fzf
            gaming-packages
            git
            run0
            gnome
            hex
            jq
            keepassxc
            # k8s
            ktalk
            komikku
            loop-messenger
            nvim
            nix-update-git
            # radar
            shortwave
            tealdeer
            zen-browser
            xdg
            zsh
            uv
            mangohud
            sps
            # sofka
            podman
            zed
            vesktop
            remmina
            ptyxis
            onlyoffice
            easyeffects
            steam
            vintage-story
            prism-launcher
            wfetch
          ];

          home = {
            inherit username;
            homeDirectory = osConfig.users.users.${username}.home;
            stateVersion = "26.05";
          };
        };
    };
}
