{
  flake-file.inputs.wfetch = { ... }: {
    url = "github:iynaix/wfetch";
    # don't follow nixpkgs to use the cache
    inputs.flake-parts.follows = "flake-parts";
  };

  flake.homeModules.wfetch =
    {
      inputs,
      system,
      lib,
      ...
    }:
    {
      home.packages = with inputs; [ wfetch.packages.${system}.wfetch ];

      programs.zsh = {
        initContent = lib.mkAfter ''
          wfetch() {
            command ${inputs.wfetch.packages.${system}.wfetch}/bin/wfetch \
              --wallpaper \
              --challenge \
              --challenge-timestamp "$(stat -c '%W' /nix)" \
              --challenge-years 5 \
              --challenge-type nix \
              "$@"
          }

          if [[ -o interactive ]]; then
            wfetch
          fi
        '';
      };
    };

}
