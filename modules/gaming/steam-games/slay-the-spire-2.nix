{
  steamConfig.apps."Slay the Spire 2" = {
    id = 2868840;
    betaBranch = "public-beta";
    env.PROTON_ENABLE_WAYLAND = "1";
    args = [
      "--rendering-driver"
      "vulkan"
    ];
    wrappers = [
      "mangohud"
      "gamemoderun"
    ];
  };
}
