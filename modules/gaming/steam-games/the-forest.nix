{
  steamConfig.apps."The Forest" = {
    id = 242760;
    env.WINE_CPU_TOPOLOGY = "8:0,1,2,3,4,5,6,7";
    wrappers = [ "gamemoderun" ];
  };
}
