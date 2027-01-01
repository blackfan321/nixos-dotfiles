{ self, ... }:

{
  # CachyOS patch: PPD switches scx_loader modes on GNOME power profile change
  # https://github.com/CachyOS/CachyOS-PKGBUILDS/tree/master/power-profiles-daemon
  flake.overlays.ppd = _: prev: {
    power-profiles-daemon = prev.power-profiles-daemon.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [ "${self}/patches/scx-loader-mode-switching.patch" ];
      # test_multi_degredation is flaky: it matches an earlier "File monitor change happened"
      # log line and checks PerformanceDegraded before the daemon processes the new event.
      doCheck = false;
      # meson still requires UMockdev at configure time even with doCheck disabled.
      buildInputs = (old.buildInputs or [ ]) ++ [ prev.umockdev ];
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
