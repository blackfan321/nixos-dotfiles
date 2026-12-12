{
  flake-file.inputs.ncro = { ... }: {
    url = "github:manic-systems/ncro?ref=v2.4.0";
    # don't follow nixpkgs — build with ncro's own pinned toolchain
  };

  flake.nixosModules.ncro =
    {
      inputs,
      pkgs,
      lib,
      ...
    }:
    {
      imports = [
        inputs.ncro.nixosModules.default
      ];

      services.ncro = {
        enable = true;
        package = inputs.ncro.packages.${pkgs.stdenv.hostPlatform.system}.ncro;

        settings = {
          server.listen = ":7777";
          logging.timestamps = false;

          upstreams = [
            {
              # nixpkgs (RU mirror)
              url = "https://mirror.yandex.ru/nixos";
              priority = 10;
              public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
            }
            {
              # nixpkgs
              url = "https://cache.nixos.org";
              priority = 20;
              public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
            }
            {
              # my own builds fed by cachix-watch-store-agent
              url = "https://blackfan321.cachix.org";
              priority = 22;
              public_keys = [
                "blackfan321.cachix.org-1:da/P9ufTkaVQykrqU3J+KJcYYmDn8xJkMNyYZBxcFFo="
                "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
                "nkl-sofka.cachix.org-1:hLg9frFNJynrxe7SSBb/p6pbawlpZmG10bw+wLsTufw="
                "wfetch.cachix.org-1:lFMD3l0uT/M4+WwqUXpmPAm2kvEH5xFGeIld1av0kus="
              ];
            }
            {
              # Determinate Nix
              url = "https://install.determinate.systems";
              priority = 25;
              public_key = "cache.flakehub.com-3:hJuILl5sVK4iKm86JzgdXW12Y2Hwd5G07qKtHTOcDCM=";
            }
            {
              # unfree packages
              url = "https://nix-community.cachix.org";
              priority = 30;
              public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
            }
            {
              # sofka
              url = "https://nkl-sofka.cachix.org";
              priority = 35;
              public_key = "nkl-sofka.cachix.org-1:hLg9frFNJynrxe7SSBb/p6pbawlpZmG10bw+wLsTufw=";
            }
            {
              # wfetch
              url = "https://wfetch.cachix.org";
              priority = 40;
              public_key = "wfetch.cachix.org-1:lFMD3l0uT/M4+WwqUXpmPAm2kvEH5xFGeIld1av0kus=";
            }
            {
              # CachyOS kernel
              url = "https://cache.lantian.pub/lantian";
              priority = 45;
              public_key = "lantian:WVGO7vsRMSEN+h7Lp7kv6SAmrkEXgUGbbXm7jMDjBuQ=";
            }
          ];
        };
      };

      nix.settings = {
        substituters = lib.mkForce [ "http://127.0.0.1:7777" ];
        trusted-substituters = lib.mkForce [ "http://127.0.0.1:7777" ];
      };

      systemd.services.ncro.environment = {
        http_proxy = "http://127.0.0.1:2080";
        https_proxy = "http://127.0.0.1:2080";
      };
    };
}
