{
  flake.nixosModules.adios =
    { ... }:
    {
      # https://wiki.cachyos.org/configuration/general_system_tweaks/#adios-io-scheduler
      services.udev.extraRules = ''
        ACTION=="add|change", SUBSYSTEM=="block", KERNEL=="nvme*", ATTR{queue/scheduler}="adios"
      '';
    };
}
