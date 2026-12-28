{
  flake.homeModules.cli-packages =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        bc
        dysk
        just
        libnotify
        dive
        fd
        sd
        ripgrep
        sqlite
        yq
        tree
        prek
        onefetch
        mcp-nixos
        cachix
      ];
    };
}
