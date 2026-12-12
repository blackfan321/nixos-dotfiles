{
  steamConfig.apps."Valheim" = {
    id = 892970;
    env = {
      PROTON_ENABLE_WAYLAND = "1";
      DXVK_FRAME_RATE = "120";
    };
    wrappers = [ "gamemoderun" ];
  };
}
