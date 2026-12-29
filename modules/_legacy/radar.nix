{
  flake-file.inputs.radar = { ... }: {
    url = "github:michnicki/radar-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.homeModules.radar =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.radar.packages.${system}.default ];
    };
}
