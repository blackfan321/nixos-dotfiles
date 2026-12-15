{
  flake.overlays.fingerprint = _final: prev: {
    libfprint = prev.libfprint.overrideAttrs (oldAttrs: {
      version = "git";
      src = prev.fetchFromGitHub {
        owner = "archeYR";
        repo = "libfprint-CS9711";
        rev = "3c93fc2da6347624fc9c2d2f36a38fec64f99835";
        sha256 = "sha256-cZItBY2VEvuOimT8IP4SaZaNlzXtc+d+Fw3Tk3Lx5+s=";
      };
      nativeBuildInputs =
        oldAttrs.nativeBuildInputs
        ++ (with prev; [
          opencv
          cmake
          doctest
        ]);
    });
  };

  flake.nixosModules.fingerprint =
    { ... }:
    {
      services.fprintd.enable = true;
      services.fprintd.enablePam = true;

      # disable USB-autosuspend
      services.udev.extraRules = ''
        ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="2541", ATTR{idProduct}=="0236", ATTR{power/control}="on"
      '';
    };
}
