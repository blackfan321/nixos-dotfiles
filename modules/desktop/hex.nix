{
  flake-file.inputs.hex = { ... }: {
    url = "github:anomalyco/hex?ref=v3.9.1";
    inputs.nixpkgs.follows = "nixpkgs";
    inputs.home-manager.follows = "home-manager";
  };

  flake.homeModules.hex =
    { inputs, ... }:
    {
      imports = [ inputs.hex.homeManagerModules.hex ];

      programs.hex = {
        enable = true;
        autostart = true;

        model = "whisper_large_v3_turbo";
        language = "auto";
        installModel = true;

        shortcut = "f5";

        settings = {
          shortcut_mode = "hold";
          double_tap_lock = true;
          paste_last_hotkey = "control+option+v";
          recording_audio_behavior = "pause_media";
          recording_duck_volume = 0.2;
          sound_effects = true;
          sound_effect_volume = 0.5;
          sound_theme = "classic";
          typing_wpm = 40;
          history_retention = "day";
          vocabulary_boost = "normal";

          "labs.filler_words" = true;
          "labs.appearance" = true;
          "labs.appearance_theme" = "light";
        };
      };
    };

}
