{
  flake-file.inputs.loop-messenger = { ... }: {
    url = "github:blackfan321/loop-messenger-nix?ref=6.0.4";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-parts.follows = "flake-parts";
    inputs.git-hooks.follows = "git-hooks";
    inputs.import-tree.follows = "import-tree";
  };

  flake.homeModules.loop-messenger =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.loop-messenger.packages.${system}.loop-desktop ];
    };
}
