{
  flake.homeModules.prism-launcher =
    { pkgs, ... }:
    {
      programs.prismnix.instances."26.4.1" = {
        config.memory = {
          override = true;
          min = 2048;
          max = 8192;
        };

        minecraft = {
          enable = true;
          version = "26.4.1";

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
                id = "nBF8yX1c";
                file = "iris-fabric-1.12.5+mc26.4.1.jar";
                hash = "sha256-hrG8HBjR6kHSp1KjXsHxtL8vwPXJV/2liVuh/MJH9R0=";
              };
            };
          };

          packages = [
            (pkgs.prismnix.mkModrinthPkg {
              name = "fabric-api";
              id = "P7dR8mSH";
              type = "mod";
              version = {
                id = "ePTbzLyF";
                file = "fabric-api-0.170.0+26.4.1.jar";
                hash = "sha256-ZJ3xkFbaEZ/qdWFbkuwtM5mMPOwjxRnAx8f+saMLmvE=";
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
                id = "8yeb3Imo";
                file = "lithium-fabric-0.27.1+mc26.4.jar";
                hash = "sha256-usw52JInbuQdmTbx62sZKnxHu0MP817vocxrBdJw6Sc=";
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
              name = "appleskin";
              id = "EsAfCjCV";
              type = "mod";
              version = {
                id = "isur8gjV";
                file = "appleskin-fabric-mc26.4-3.0.10.jar";
                hash = "sha256-NzrRW5ohtpYfY3yCUTn55QsnJgiLB/dbijNFDc38c3w=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "entity-culling";
              id = "NNAgCjsB";
              type = "mod";
              version = {
                id = "kPeEL9g4";
                file = "entityculling-fabric-1.12.3-mc26.4.jar";
                hash = "sha256-zkCrjPQUICXp/Pyzfj4fHWYQFzya2KL6EunKcUZ8CbQ=";
              };
            })
            # mod-menu 22.0.0-rc.3 — RC, но мод безобидный (UI-меню). Стабильный релиз под 26.4.1
            # пока не вышел (последний release 20.0.5 — под 26.2). Заменить на стабильный, когда появится.
            (pkgs.prismnix.mkModrinthPkg {
              name = "mod-menu";
              id = "mOgUt4GM";
              type = "mod";
              version = {
                id = "YGfRZrvk";
                file = "modmenu-22.0.0-rc.3.jar";
                hash = "sha256-MH+9RpxQcsx+091y49OSt/YlGXJy2SJmzd6njUCt/8I=";
              };
            })
            # fishing-rod-fix: под 26.4.1 сборки нет (последняя — 26.4-v0.7, id WP0DNEPl,
            # файл fishingrodfix-26.4-v0.7.jar, sha256-jlU7sru1MYoFckjaePZsQ0rYqrLirzMpCd7FHRKfoDY=).
            # Раскомментировать, когда автор выпустит билд под 26.4.1.
            (pkgs.prismnix.mkModrinthPkg {
              name = "scalablelux";
              id = "Ps1zyz6x";
              type = "mod";
              version = {
                id = "L9ECf5wf";
                file = "ScalableLux-fabric-mc26.4.1-0.3.0-alpha.0.11-all.jar";
                hash = "sha256-w1QLCwXDkt0CDB8GCMQGFrZ+zCRPNbFYX5ElLSnSyWw=";
              };
            })
            (pkgs.prismnix.mkModrinthPkg {
              name = "jade";
              id = "nvQzSEkH";
              type = "mod";
              version = {
                id = "cyoM09gp";
                file = "Jade-mc26.4-Fabric-26.4.3.jar";
                hash = "sha256-hmvHSu5S6ol6IKB6BXnXGtGpjxH9U+pxS537dl2MKcw=";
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
