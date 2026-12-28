{
  flake.overlays.snx-rs = _final: prev: {
    snx-rs = prev.snx-rs.overrideAttrs (old: rec {
      version = "6.9.1";
      src = prev.fetchFromGitHub {
        owner = "ancwrd1";
        repo = "snx-rs";
        rev = "v${version}";
        hash = "sha256-O8MspfkmoEtduVHc6nM4N1w5oQvhX29AgMtNX6E2qRU=";
      };
      cargoHash = "sha256-UX7Q8XEGZjFqmhO/VxSQ8slLbXlpwWwzu3wjoaWrLig=";
      doCheck = false;
      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ prev.makeWrapper ];
      postInstall = (old.postInstall or "") + ''
        wrapProgram $out/bin/snx-rs-gui \
          --prefix LD_LIBRARY_PATH : ${
            prev.lib.makeLibraryPath (
              with prev;
              [
                wayland
                libxkbcommon
                libGL
              ]
            )
          }
        mkdir -p $out/share/icons/hicolor/scalable/apps
        install -m644 ${src}/package/icons/*.svg \
          -t $out/share/icons/hicolor/scalable/apps/
        mkdir -p $out/share/icons/MoreWaita/symbolic/apps \
          $out/share/icons/MoreWaita/scalable/apps
        install -m644 ${src}/package/icons/*.svg \
          -t $out/share/icons/MoreWaita/symbolic/apps/
        install -m644 ${src}/package/icons/*.svg \
          -t $out/share/icons/MoreWaita/scalable/apps/
        mkdir -p $out/share/applications $out/etc/xdg/autostart
        # https://github.com/NixOS/nixpkgs/pull/601434
        sed 's|/usr/bin/snx-rs-gui|snx-rs-gui|g' \
          ${src}/package/snx-rs-gui.desktop \
          | tee $out/share/applications/snx-rs-gui.desktop \
          > $out/etc/xdg/autostart/snx-rs-gui.desktop
      '';
    });
  };

  flake.nixosModules.snx-rs =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.snx-rs ];

      networking.firewall.checkReversePath = "loose";

      systemd.services.snx-rs = {
        description = "SNX-RS VPN client";
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];
        wantedBy = [ "multi-user.target" ];
        serviceConfig = {
          ExecStart = "${pkgs.snx-rs}/bin/snx-rs -m command";
          Type = "simple";
          Restart = "on-failure";
        };
      };
    };
}
