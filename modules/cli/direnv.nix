{ inputs, ... }:

{
  flake-file.inputs.direnvis = { ... }: {
    url = "git+https://codeberg.org/nouritsu/direnvis?ref=refs/tags/v0.1.0";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  # use detsys nix instead of vanilla one
  flake.overlays.nix-direnv = _final: prev: {
    nix-direnv = prev.nix-direnv.override {
      nix = inputs.detsys-nix.packages.${prev.stdenv.hostPlatform.system}.default;
    };
  };

  flake.homeModules.direnv =
    { inputs, pkgs, ... }:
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

      imports = [ inputs.direnvis.homeModules.default ];

      programs.direnvis = {
        enable = true;
        settings = {
          style = "plain"; # plain / devenv / nouritsu
          glyphs = "nerd";
        };
      };
    };
}
