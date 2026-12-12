{ inputs, ... }:

{
  flake-file.inputs.nix-gen = { ... }: {
    url = "github:htelsiz/nix-gen?ref=v0.3.0";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.nixosModules.nix-gen =
    { ... }:
    {
      imports = [ inputs.nix-gen.nixosModules.default ];

      programs.nix-gen = {
        enable = true;
      };
    };
}
