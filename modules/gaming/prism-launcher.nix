{ inputs, ... }:

{
  flake-file.inputs.prism-launcher = { ... }: {
    url = "github:qacow37/prismnix";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.home-manager.follows = "home-manager";
  };
  flake.overlays.prism-launcher = inputs.prism-launcher.overlays.default;

  flake.homeModules.prism-launcher =
    { inputs, pkgs, ... }:
    {
      imports = [ inputs.prism-launcher.homeModules.prismnix ];

      programs.prismnix = {
        enable = true;
        package = pkgs.prismlauncher;

        instances."26.3" = {
          config = {
            memory = {
              override = true;
              min = 2048;
              max = 8192;
            };
          };

          minecraft = {
            enable = true;
            version = "26.3";

            mod-loader = {
              enable = true;
              loader = "fabric";
              version = "0.20.0";
            };

            shader-loader = {
              enable = true;
              loader = "iris";
              package = pkgs.prismnix.mkModrinthPkg {
                name = "iris";
                id = "YL57xq9U";
                type = "mod";
                version = {
                  id = "vTN4NRGW";
                  file = "iris-fabric-1.11.7+mc26.3.jar";
                  hash = "sha256-g6tNMBPdVqwFrlA6L1lpaJEQAcTvPYLFnFx55kw03Zg=";
                };
              };
            };

            packages = [
              (pkgs.prismnix.mkModrinthPkg {
                name = "fabric-api";
                id = "P7dR8mSH";
                type = "mod";
                version = {
                  id = "LEklt8GT";
                  file = "fabric-api-0.164.0+26.3.jar";
                  hash = "sha256-WnUZhxWlCoZ4dlhhewO5famTbTLfBIlnSMEhNbpwneM=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "sodium";
                id = "AANobbMI";
                type = "mod";
                version = {
                  id = "bAZQdGpg";
                  file = "sodium-fabric-0.9.2+mc26.3.jar";
                  hash = "sha256-h6W7Offm5BEG538SL4L8k/nTvAtuvLdGsxQXKkRqKHo=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "lithium";
                id = "gvQqBUqZ";
                type = "mod";
                version = {
                  id = "xS0Q8LSi";
                  file = "lithium-fabric-0.26.2+mc26.3.jar";
                  hash = "sha256-C+Wxfvn26SRM0HsksidVOnOuwM+TFYzygJnzCUwWfxs=";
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
                  id = "LeMuMhLv";
                  file = "MouseTweaks-fabric-mc26.3-2.31.jar";
                  hash = "sha256-f6Nd9WjIcMRf0UTcmlQTlFne2CNhXdoyvAnZAlgx5lU=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "fishing-rod-fix";
                id = "x9ISUf1U";
                type = "mod";
                version = {
                  id = "tBPcVWlJ";
                  file = "fishingrodfix-26.3-v0.6.jar";
                  hash = "sha256-UgmIHkq8JH1QPv/y/c1yhwvFXY8HPdKaJPmQli944U0=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "scalablelux";
                id = "Ps1zyz6x";
                type = "mod";
                version = {
                  id = "g4eqNSKd";
                  file = "ScalableLux-fabric-mc26.3-0.3.0-alpha.0.6-all.jar";
                  hash = "sha256-6RN6BP3vyk/R9HQKs9xhlLXqfBVFbGaRN2uRAFOFOik=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "jade";
                id = "nvQzSEkH";
                type = "mod";
                version = {
                  id = "71CTWqdE";
                  file = "Jade-mc26.3-Fabric-26.3.5.jar";
                  hash = "sha256-SJnWxgr6KvhZs6fggk0O9rQE8mRY+DHj2Hf6o2vprxw=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "presence-footsteps";
                id = "rcTfTZr3";
                type = "mod";
                version = {
                  id = "UUNiN7Tm";
                  file = "PresenceFootsteps-1.14.0+26.3.jar";
                  hash = "sha256-7vvOCNPaW2/Pe0f+M2h3KY+fT5hYfTUTdceFLlZliHM=";
                };
              })
              (pkgs.prismnix.mkModrinthPkg {
                name = "complementary-reimagined";
                id = "HVnmMxH1";
                type = "shader";
                version = {
                  id = "Bqen1mJX";
                  file = "ComplementaryReimagined_r5.9.3.zip";
                  hash = "sha256-/tbIeecyz3/HvGVw67He9DI1qn6W9ihZ+9vb+gtISzg=";
                };
              })
            ];
          };
        };
      };

      programs.steam.config.nonSteamApps."Prism Launcher" = {
        seed = "prismlauncher";
        target = pkgs.prismlauncher;
        wrappers = [ "gamemoderun" ];
        artwork = {
          icon = pkgs.fetchurl {
            url = "https://cdn2.steamgriddb.com/icon/bb8bf48a4f86fb1a77d0d0953d87958e.png";
            hash = "sha256-Kp+0iidypZdcCWLnu1QmzqtB/G+oXlvf6nUsZp/nFGc=";
          };
          cover = pkgs.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/c4626abae9280456d8dd7ea8f518af7c.png";
            hash = "sha256-Iji4R79l/O8yjEwaw0cqZdsY82z2c8SIYxrDSxC6vOM=";
          };
          header = pkgs.fetchurl {
            url = "https://cdn2.steamgriddb.com/grid/e1e13e230874060d4397c0b1680b1a6f.png";
            hash = "sha256-/pBvK4YAlvEfv7eOct+dw15KMYwQjM58bu78eFFP+Fo=";
          };
          hero = pkgs.fetchurl {
            url = "https://cdn2.steamgriddb.com/hero/77fd1d4f4e2edb4384e207a1ab551f9f.png";
            hash = "sha256-tdg3VaLyP9RFMHQmyVo8DaYcjKByRQQh+0b3Om/3GtM=";
          };
          logo = pkgs.fetchurl {
            url = "https://cdn2.steamgriddb.com/logo/4e43d1f5709b2bdd5a0c7a5bcb529991.png";
            hash = "sha256-jHt+WNgwd2RNho6i1jwdYXeJWgwCcgX3/1+lWLranGY=";
          };
        };
      };
    };

}
