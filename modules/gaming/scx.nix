{ self, ... }:

{
  # CachyOS patch: PPD switches scx_loader modes on GNOME power profile change
  # https://github.com/CachyOS/CachyOS-PKGBUILDS/tree/master/power-profiles-daemon
  flake.overlays.ppd = _final: prev: {
    power-profiles-daemon = prev.power-profiles-daemon.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [ "${self}/patches/scx-loader-mode-switching.patch" ];
    });
  };

  flake.nixosModules.scx = { ... }: {
    services.scx-loader = {
      enable = true;
      config = {
        default_sched = "scx_lavd";
        default_mode = "Auto";
      };
    };
  };
}
