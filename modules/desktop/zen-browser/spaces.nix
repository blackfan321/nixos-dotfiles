{
  flake.homeModules."zen-browser" =
    { username, ... }:

    {
      programs.zen-browser.profiles.${username}.spaces = {
        Home = {
          position = 1000;
          icon = "🏠️";
        };

        Work = {
          position = 2000;
          icon = "💻️";
          container = 2;
          theme = {
            colors = [
              {
                red = 240;
                green = 168;
                blue = 196;
                algorithm = "floating";
                type = "explicit-lightness";
                lightness = 80;
              }
            ];
            opacity = 0.5;
          };
        };

        Ayakashigami = {
          position = 3000;
          icon = "📔";
          container = 1;
          theme = {
            colors = [
              {
                red = 107;
                green = 125;
                blue = 173;
                algorithm = "analogous";
                type = "explicit-lightness";
                lightness = 55;
              }
              {
                red = 144;
                green = 107;
                blue = 174;
                algorithm = "analogous";
                type = "explicit-lightness";
                lightness = 55;
              }
              {
                red = 107;
                green = 174;
                blue = 168;
                algorithm = "analogous";
                type = "explicit-lightness";
                lightness = 55;
              }
            ];
            opacity = 0.475;
          };
        };
      };
    };
}
