{ inputs, ... }:

{
  flake-file.inputs.git-hooks = { ... }: {
    url = "github:cachix/git-hooks.nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  perSystem =
    { pkgs, system, ... }:
    let
      prek = inputs.git-hooks.lib.${system}.run {
        src = inputs.self;
        package = pkgs.prek;
        hooks = {
          treefmt = {
            enable = true;
            priority = 1;
            package = pkgs.treefmt;
            settings.formatters = [
              pkgs.nixfmt-rs
              pkgs.taplo
              pkgs.just
            ];
          };

          deadnix = {
            enable = true;
            priority = 2;
          };

          statix = {
            enable = true;
            priority = 3;
          };

          trim-trailing-whitespace = {
            enable = true;
            priority = 4;
            args = [ "--markdown-linebreak-ext=md" ];
          };

          end-of-file-fixer = {
            enable = true;
            priority = 5;
          };

          check-added-large-files = {
            enable = true;
            priority = 6;
            args = [ "--maxkb=500" ];
          };

          forbid-new-submodules = {
            enable = true;
            priority = 7;
          };
        };
      };
    in
    {
      checks.prek = prek;
    };
}
