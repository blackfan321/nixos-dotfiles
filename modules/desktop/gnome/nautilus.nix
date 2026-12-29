{
  flake-file.inputs.nautilus-open-in-zed = { ... }: {
    url = "github:hrbtk/nautilus-open-in-zed";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.nixosModules.gnome =
    { ... }:
    {
      # implicitly installs nautilus-python as well
      programs.nautilus-open-any-terminal = {
        enable = true;
        terminal = "ptyxis";
      };
    };

  flake.homeModules.gnome =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.nautilus-open-in-zed.packages.${system}.nautilus-open-in-zed ];
    };
}
