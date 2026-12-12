{
  # nix fmt — zero-setup formatter (nixfmt + tree-walk)
  perSystem =
    { pkgs, ... }:
    {
      formatter = pkgs.nixfmt-tree;
    };
}
