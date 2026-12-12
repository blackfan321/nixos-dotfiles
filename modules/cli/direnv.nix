{ inputs, ... }:

{
  # use detsys nix instead of vanilla one
  flake.overlays.nix-direnv = _final: prev: {
    nix-direnv = prev.nix-direnv.override {
      nix = inputs.detsys-nix.packages.${prev.stdenv.hostPlatform.system}.default;
    };
  };

  flake.homeModules.direnv =
    { pkgs, ... }:
    {
      programs.direnv = {
        enable = true;
        package = pkgs.direnv;

        enableZshIntegration = true;
        silent = true;

        nix-direnv = {
          enable = true;
          package = pkgs.nix-direnv;
        };
      };
    };
}
