{
  flake-file.inputs.ktalk = { ... }: {
    url = "github:blackfan321/ktalk-nix?ref=3.8.0";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.flake-parts.follows = "flake-parts";
    inputs.git-hooks.follows = "git-hooks";
    inputs.import-tree.follows = "import-tree";
  };

  flake.homeModules.ktalk =
    { inputs, system, ... }:
    {
      home.packages = [ inputs.ktalk.packages.${system}.ktalk ];
    };
}
