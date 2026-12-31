{
  flake.homeModules.opencode =
    {
      lib,
      pkgs,
      self,
      ...
    }:
    let
      secrets = import "${self}/secrets/opencode.nix";
    in
    {
      programs.opencode = {
        enable = true;
        package = pkgs.opencode;
        mutableSettings = false;

        extraPackages = with pkgs; [
          github-mcp-server
          mcp-nixos
        ];

        settings = {
          shell = "/usr/bin/env zsh";

          providers."polza.ai" = {
            package = "@ai-sdk/openai-compatible";
            settings = {
              baseURL = "https://polza.ai/api/v1";
              apiKey = secrets.polzaApiKey;
            };
            models = {
              "z-ai/glm-5.4" = {
                name = "GLM 5.4";
              };
              "z-ai/glm-5.3-flash" = {
                name = "GLM 5.3 Flash";
              };
              "deepseek/deepseek-v4.1-flash-1214@provider=scx-ai-gp" = {
                name = "DeepSeek V4.1 Flash";
              };
            };
          };

          permissions = [
            {
              action = "shell";
              resource = "git push *";
              effect = "ask";
            }
            {
              action = "shell";
              resource = "git commit *";
              effect = "ask";
            }
          ];

          enableMcpIntegration = true;

          mcp.servers = {
            github = {
              type = "local";
              command = [
                (lib.getExe pkgs.github-mcp-server)
                "stdio"
              ];
              environment = {
                GITHUB_PERSONAL_ACCESS_TOKEN = secrets.githubToken;
              };
            };
            nixos = {
              type = "local";
              command = [ (lib.getExe pkgs.mcp-nixos) ];
            };
          };
        };
      };
    };
}
