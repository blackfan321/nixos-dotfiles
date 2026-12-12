{
  flake.nixosModules.base =
    { inputs, pkgs, ... }:
    {
      time.timeZone = "Europe/Moscow";

      environment.systemPackages = with pkgs; [
        git
        vim
        doggo
        wget2
        killall
        htop
        file
        unzip
        unixtools.netstat
        inetutils
        pciutils
        mtr
        git-crypt
      ];

      nix.channel.enable = false;

      nixpkgs.config = {
        allowUnfree = true;
        ## https://github.com/NixOS/nixpkgs/issues/410814
        problems.handlers."gtk+".broken = "warn";
      };

      # все оверлеи флейка (flake.overlays.<имя>) применяются здесь
      nixpkgs.overlays = builtins.attrValues inputs.self.overlays;

      boot = {
        tmp.cleanOnBoot = true;

        # ntfs3 (in-kernel) sucks, use ntfs-3g
        supportedFilesystems = [ "ntfs" ];
        blacklistedKernelModules = [ "ntfs3" ];
      };

      fonts.packages = with pkgs; [
        nerd-fonts.jetbrains-mono
        nerd-fonts.symbols-only
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-color-emoji
      ];

      i18n = {
        defaultLocale = "en_US.UTF-8";
        extraLocaleSettings = {
          LC_ADDRESS = "ru_RU.UTF-8";
          LC_IDENTIFICATION = "ru_RU.UTF-8";
          LC_MEASUREMENT = "ru_RU.UTF-8";
          LC_MONETARY = "ru_RU.UTF-8";
          LC_NAME = "ru_RU.UTF-8";
          LC_NUMERIC = "ru_RU.UTF-8";
          LC_PAPER = "ru_RU.UTF-8";
          LC_TELEPHONE = "ru_RU.UTF-8";
          LC_TIME = "ru_RU.UTF-8";
        };
      };

      services.xserver.xkb = {
        layout = "us,ru";
        variant = "";
      };

      services.journald.settings.Journal = {
        Storage = "persistent";
        Compress = "yes";

        SystemMaxUse = "500M";
        SystemKeepFree = "1G";
        SystemMaxFileSize = "50M";
        RuntimeMaxUse = "100M";

        MaxFileSec = "1day";
        MaxRetentionSec = "2week";

        MaxLevelStore = "info";
      };

      documentation = {
        doc.enable = false;
        info.enable = false;
        nixos.enable = false;
      };

      security.sudo.enable = false;

      networking = {
        modemmanager.enable = false;
        firewall.enable = false;
      };

      programs = {
        nano.enable = false;
        nix-ld.enable = true;
      };
    };
}
