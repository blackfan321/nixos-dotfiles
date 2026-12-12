{
  flake.nixosModules.nvim =
    { pkgs, ... }:
    {
      programs.neovim = {
        enable = true;
        package = pkgs.neovim-unwrapped;

        defaultEditor = true;
        vimAlias = true;

        configure.customLuaRC = ''
          vim.opt.number = true
        '';
      };
    };

  flake.homeModules.nvim =
    { pkgs, ... }:
    {
      programs.neovim = {
        enable = true;
        package = pkgs.neovim-unwrapped;

        defaultEditor = true;
        vimAlias = true;

        initLua = ''
          vim.opt.number = true
        '';
      };
    };
}
