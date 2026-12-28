{
  flake.nixosModules.cachix =
    { inputs, lib, ... }:
    let
      cachix = import "${inputs.self}/secrets/cachix.nix";
    in
    {
      system.activationScripts.cachixToken = lib.stringAfter [ "users" ] ''
        printf '%s\n' "${cachix.authToken}" > /etc/cachix-token
        chmod 600 /etc/cachix-token
      '';

      services.cachix-watch-store = {
        enable = true;
        cacheName = "blackfan321";
        cachixTokenFile = "/etc/cachix-token";
      };

      systemd.services.cachix-watch-store-agent.environment = {
        http_proxy = "http://127.0.0.1:2080";
        https_proxy = "http://127.0.0.1:2080";
      };
    };
}
