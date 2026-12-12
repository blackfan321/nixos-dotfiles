{
  flake.nixosModules.bbr =
    { ... }:
    {
      boot = {
        kernelModules = [ "tcp_bbr3" ];
        kernel.sysctl = {
          "net.core.default_qdisc" = "fq";
          "net.ipv4.tcp_congestion_control" = "bbr3";
        };
      };
    };
}
