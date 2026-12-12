{
  flake.nixosModules.podman =
    { pkgs, ... }:
    {
      virtualisation.podman = {
        enable = true;
        package = pkgs.podman;

        # docker alias
        dockerCompat = true;

        # allow containers talk to each other
        defaultNetwork.settings.dns_enabled = true;

        autoPrune = {
          enable = true;
          dates = "*-*-1/3 23:00";
        };
      };

      environment.systemPackages = [ pkgs.podman-compose ];
    };

  flake.homeModules.podman =
    { pkgs, ... }:
    {
      services.podman = {
        enable = true;
        package = pkgs.podman;

        settings = {
          containers.engine.compose_warning_logs = false;

          storage.storage = {
            driver = "overlay";
          };

          policy = {
            default = [ { type = "insecureAcceptAnything"; } ];
          };

          registries = {
            search = [
              "docker.io"
              "quay.io"
              "ghcr.io"
              "gcr.io"
              "registry.ugsk.ru"
              "prod-registry.ugsk.ru"
            ];
          };
        };
      };
    };
}
