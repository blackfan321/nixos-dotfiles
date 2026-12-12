{
  flake-file.inputs.text-extractor-ocr = { ... }: {
    url = "github:blackfan321/text-extractor-ocr-nix";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  flake.homeModules.gnome =
    {
      pkgs,
      inputs,
      system,
      ...
    }:

    {
      home.packages =
        with pkgs;
        [
          morewaita-icon-theme
        ]
        ++ [
          inputs.text-extractor-ocr.packages.${system}.text-extractor-ocr
        ];
    };

}
