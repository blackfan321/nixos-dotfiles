{
  flake.homeModules.cli-packages =
    {
      inputs,
      system,
      pkgs,
      ...
    }:
    {
      home.packages =
        (with pkgs; [
          bc
          dysk
          just
          libnotify
          asciinema
          dive
          fd
          sd
          ripgrep
          sqlite
          tokei
          yq
          btop
          tree
          prek
          onefetch
          mcp-nixos
          betterleaks
          cachix
          kdePackages.ktouch
          kubeconform
          kubernetes-helm
        ])
        ++ [
          inputs.nix-update-git.packages.${system}.nix-update-git
        ];
    };
}
