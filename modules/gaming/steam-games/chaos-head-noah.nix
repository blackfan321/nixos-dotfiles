{
  steamConfig.apps."CHAOS;HEAD NOAH" = {
    id = 1961950;
    language = "english";
    env = {
      PROTON_ENABLE_WAYLAND = "1";
      DXVK_FRAME_RATE = "60";
    };
    wrappers = [ "gamemoderun" ];
  };
}
