{
  flake.homeModules.prism-launcher =
    { pkgs, ... }:
    {
      programs.prismnix.instances."26.4" = {
        config.memory = {
          override = true;
          min = 2048;
          max = 8192;
        };

        minecraft = {
          enable = true;
          version = "26.4";

          mod-loader = {
            enable = true;
            loader = "fabric";
            version = "0.20.1";
          };

          shader-loader = {
            enable = true;
            loader = "iris";
            package = pkgs.prismnix.mkModrinthPkg {
              name = "iris";
              id = "YL57xq9U";
              type = "mod";
              version = {
                id = "ZPKMScvh";
                file = "iris-fabric-1.12.4+mc26.4.jar";
                hash = "sha256-6REKXP9alSnQIr+U42qf3LUx/qMdfGRxR6SA7UDuvEU=";
              };
            };
          };

          packages = [
            (pkgs.prismnix.mkModrinthPkg {
              name = "fabric-api";
              id = "P7dR8mSH";
              type = "mod";
              version = {
                id = "7GNp109z";
                file = "fabric-api-0.169.4+26.4.jar";
                hash = "sha256-eJ6utIPcR+smlGVQ499nXEQFHZL3xdFlilhenF/MKac=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "sodium";
              id = "AANobbMI";
              type = "mod";
              version = {
                id = "Q5eO2uNw";
                file = "sodium-fabric-0.9.4+mc26.4.jar";
                hash = "sha256-vAun7oI7g7FBBk18xqbErRw2RnXKkATQv6Odyz4QBM4=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "lithium";
              id = "gvQqBUqZ";
              type = "mod";
              version = {
                id = "TeGISspc";
                file = "lithium-fabric-0.27.0+mc26.4.jar";
                hash = "sha256-IqmmPZ32U+jJ78sZf3yBbpJRCdy1qE1pXuf0QA9Enh8=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "ferritecore";
              id = "uXXizFIs";
              type = "mod";
              version = {
                id = "d5ddUdiB";
                file = "ferritecore-9.0.0-fabric.jar";
                hash = "sha256-ITlmxy7ZZ6zHOSvrKKhm+6MB/1a5l2wueAHC233mvyI=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "mouse-tweaks";
              id = "aC3cM3Vq";
              type = "mod";
              version = {
                id = "pzdze2tj";
                file = "MouseTweaks-fabric-mc26.4-2.32.jar";
                hash = "sha256-eb3XZdm+MGneAjE3LP6+NfPjF5AdBBYAqR6OS7+ytio=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "fishing-rod-fix";
              id = "x9ISUf1U";
              type = "mod";
              version = {
                id = "WP0DNEPl";
                file = "fishingrodfix-26.4-v0.7.jar";
                hash = "sha256-jlU7sru1MYoFckjaePZsQ0rYqrLirzMpCd7FHRKfoDY=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "scalablelux";
              id = "Ps1zyz6x";
              type = "mod";
              version = {
                id = "819FoL1q";
                file = "ScalableLux-fabric-mc26.4-0.3.0-alpha.0.10-all.jar";
                hash = "sha256-/GcLhtMgYbqPoW8t63ZJPptXdfZuPrutoHw5XVT92+E=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "jade";
              id = "nvQzSEkH";
              type = "mod";
              version = {
                id = "kLlEF7fh";
                file = "Jade-mc26.4-Fabric-26.4.2.jar";
                hash = "sha256-K1D+2IkbMrcc2moGKubQsyj2UDktLfiYYHJjf0xDxSI=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "presence-footsteps";
              id = "rcTfTZr3";
              type = "mod";
              version = {
                id = "aJZyhTdm";
                file = "PresenceFootsteps-1.15.0+26.4.jar";
                hash = "sha256-qLwGcAld2VmgCE9t8L+Q1g7K6kCEz6IZAdBtMRmvN+0=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "complementary-reimagined";
              id = "HVnmMxH1";
              type = "shader";
              version = {
                id = "fokAwHpM";
                file = "ComplementaryReimagined_r5.10.1.zip";
                hash = "sha256-9ARAkWUVzhfOUfhql0s/y/QLKad2E4qy0x06KmzFqSg=";
              };
            })
          ];
        };
      };
    };
}
