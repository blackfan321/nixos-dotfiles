{
  flake.homeModules.sofka =
    { inputs, system, ... }:
    {
      imports = [ inputs.sofka.homeManagerModules.default ];

      programs.sofka = {
        enable = true;
        package = inputs.sofka.packages.${system}.sofka;
      };
    };

  flake-file.inputs.sofka = { ... }: {
    url = "github:nklmilojevic/sofka?ref=v0.44.1";
    inputs.home-manager.follows = "home-manager";
  };
}
