{
  steamConfig.apps."Black Mesa" = {
    id = 362890;
    env = {
      PROTON_ENABLE_WAYLAND = "1";
      PROTON_FORCE_LARGE_ADDRESS_AWARE = "1";
      PROTON_USE_WOW64 = "1";
    };
    wrappers = [ "gamemoderun" ];
  };
}
