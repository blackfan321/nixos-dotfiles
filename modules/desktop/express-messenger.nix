{
  flake-file.inputs.express-messenger = { ... }: {
    url = "github:blackfan321/express-messenger-nix?ref=3.80.72";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-parts.follows = "flake-parts";
    inputs.git-hooks.follows = "git-hooks";
    inputs.import-tree.follows = "import-tree";
  };

  flake.homeModules.express-messenger =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.express-messenger.packages.${system}.express ];
    };
}
