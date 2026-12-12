{
  steamConfig.apps."Trails in the Sky 1st Chapter" = {
    id = 3375780;
    env = {
      PROTON_ENABLE_WAYLAND = "1";
      DXVK_FRAME_RATE = "170";
      WINEDLLOVERRIDES = "xinput1_4=n,b";
    };
    wrappers = [
      "hdr-hook"
      "gamemoderun"
    ];
  };
}
