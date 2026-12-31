set shell := ["zsh", "-cu"]

cachix-cache := "blackfan321"

[private]
default:
    @just --choose

[private]
_add-label:
    vim \
      -c 'inoremap <buffer> <Space> -' \
      -c 'autocmd BufWritePre <buffer> silent! %s/ /-/ge | silent! %s/[^a-zA-Z0-9:_.-]//ge' \
      .nixos-label
    git add .nixos-label

[group('flake')]
check:
    nix flake check

[group('flake')]
update:
    nix flake update

[group('flake')]
bump-inputs:
    nix-update-git update --rule flake-file
    just generate-flake

[group('flake')]
generate-flake:
    nix run .#write-flake
    git diff --stat flake.lock

[group('nh')]
switch: _add-label
    nh os switch

[group('nh')]
switch-update: _add-label
    nh os switch --update

[group('nh')]
boot: _add-label
    nh os boot

[group('nh')]
boot-update: _add-label
    nh os boot --update

[group('nh')]
clean:
    nh clean all --ask --keep-since 7d --optimise

[group('prek')]
prek-install:
    nix develop -c prek install

[group('prek')]
prek-uninstall:
    nix develop -c prek uninstall

[group('prek')]
prek-run:
    nix develop -c prek run --all-files

[group('cachix')]
cachix-push:
    nix path-info -r /run/current-system \
        | fzf --delimiter='-' --with-nth=2.. \
        | xargs -r cachix push {{ cachix-cache }}
