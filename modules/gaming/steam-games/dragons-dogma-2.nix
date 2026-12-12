{
  steamConfig.apps."Dragon's Dogma 2" = {
    id = 2054970;
    language = "russian";
    env = {
      PROTON_FSR4_UPGRADE = "1";
      PROTON_ENABLE_WAYLAND = "1";
    };
    wrappers = [
      "hdr-hook"
      "gamemoderun"
    ];
  };
}
