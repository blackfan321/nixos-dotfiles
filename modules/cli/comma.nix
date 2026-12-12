{ inputs, ... }:

{
  flake-file.inputs.nix-index-database = { ... }: {
    url = "github:nix-community/nix-index-database";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  # use detsys nix instead of vanilla one
  flake.overlays.comma = _final: prev: {
    comma = prev.comma.override {
      nix = inputs.detsys-nix.packages.${prev.stdenv.hostPlatform.system}.default;
    };
  };

  flake.nixosModules.comma =
    { inputs, pkgs, ... }:
    {
      imports = with inputs; [ nix-index-database.nixosModules.default ];

      programs = {
        nix-index-database = {
          enable = true;
          comma.enable = true;
        };
        nix-index = {
          enable = true;
          enableZshIntegration = true;
          package =
            inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.nix-index-with-small-db;
        };
      };
    };
}
