{
  flake-file.inputs.nix-update-git = {...}: {
    url = "github:yuxqiu/nix-update-git?ref=v0.7.0";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.homeModules.nix-update-git =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.nix-update-git.packages.${system}.nix-update-git ];
    };
}
