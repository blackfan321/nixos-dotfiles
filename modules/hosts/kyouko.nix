{ inputs, ... }:

let
  windowsEspGuid = "50c09ef9-11c9-45b5-8fc8-805ff09e4924";
in

{
  flake-file.inputs.cachyos-kernel = { ... }: {
    url = "github:xddxdd/nix-cachyos-kernel?ref=release";
    # don't follow nixpkgs to use the cache
    inputs.flake-parts.follows = "flake-parts";
  };

  flake.overlays.cachyos-kernel = inputs.cachyos-kernel.overlays.pinned;

  flake.nixosModules.kyouko =
    {
      inputs,
      self,
      pkgs,
      ...
    }:
    {
      networking.hostName = "kyouko";
      nixpkgs.hostPlatform = "x86_64-linux";
      system.stateVersion = "26.05";

      boot.loader.limine = {
        resolution = "3440x1440";
        style = {
          wallpapers = [ "${self}/assets/boot-wallpaper.png" ];
          wallpaperStyle = "stretched";
          interface.resolution = "3440x1440";
        };
      };

      boot = {
        # xone: medusalix 0.5.8 ломается на 7.4 — пин на форк dlundqvist
        kernelPackages =
          let
            kp = pkgs.cachyosKernels.linuxPackages-cachyos-latest-lto-zen4;
          in
          kp.extend (
            _final: prev: {
              xone = prev.xone.overrideAttrs (_old: {
                name = "xone-0.6.0";
                src = pkgs.fetchFromGitHub {
                  owner = "dlundqvist";
                  repo = "xone";
                  rev = "a8da16a3e1f90266c32b3fc35326a1ffb00ad6fe";
                  hash = "sha256-arvxHaUL+yWB49eBUOlB4JUhpAFCTSdx5QsLqLl7VkY=";
                };
              });
            }
          );

        kernel.sysctl."vm.max_map_count" = 262144;

        initrd = {
          availableKernelModules = [
            "nvme"
            "xhci_pci"
            "ahci"
            "usbhid"
            "usb_storage"
            "sd_mod"
          ];
          kernelModules = [ ];
        };

        kernelModules = [ ];

        loader.limine.extraEntries = ''
          /Windows 11
              protocol: efi
              path: guid(${windowsEspGuid}):/EFI/Microsoft/Boot/bootmgfw.efi
        '';
      };

      fileSystems = {
        "/" = {
          device = "/dev/disk/by-uuid/7611b7ff-332f-4c68-827e-0a1461a963e9";
          fsType = "ext4";
        };
        "/boot" = {
          device = "/dev/disk/by-uuid/3AC2-EFC3";
          fsType = "vfat";
          options = [
            "fmask=0077"
            "dmask=0077"
          ];
        };
      };

      hardware = {
        enableRedistributableFirmware = true;
        cpu.amd.updateMicrocode = true;
        graphics = {
          enable = true;
          enable32Bit = true;
        };
      };

      imports = with inputs.self.nixosModules; [
        base
        comma
        home-manager
        blackfan321
        networking
        detsys-nix
        nh
        nvim
        userborn
        resolved
        limine
        gnome
        zsh

        adios
        appimage
        bbr
        cachix
        fstrim
        fingerprint
        fwupd
        gamemode
        keepassxc
        nix-gen
        ntsync
        ncro
        openvpn
        podman
        run0
        scx
        steam
        throne
        uutils
        vlc
        xone
        snx-rs
      ];
    };

}
