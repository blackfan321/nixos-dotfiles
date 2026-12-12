{
  flake.homeModules.git =
    { self, pkgs, ... }:
    let
      personal = import "${self}/secrets/git/personal.nix";
      ugsk = import "${self}/secrets/git/ugsk.nix";
    in
    {
      programs.zsh.shellAliases.g = "git";

      programs.git = {
        enable = true;
        package = pkgs.gitFull;

        settings = {
          user.name = personal.name;
          user.email = personal.email;
          credential.helper = "libsecret";
        };

        signing = {
          key = personal.signingKey;
          format = "ssh";
          signByDefault = true;
          allowedSigners = ''
            ${personal.email} namespaces="git" ${personal.signingKey}
            ${ugsk.email} namespaces="git" ${ugsk.signingKey}
          '';
        };

        includes = [
          {
            # Work config
            condition = "gitdir:~/Projects/UGSK/";
            contents = {
              user = {
                inherit (ugsk) name email signingKey;
              };
              core.sshCommand = "ssh -i ~/.ssh/ugsk";
              http.proxy = "";
              https.proxy = "";
            };
          }
          {
            # gitea.apollo-kitten.space
            condition = "gitdir:~/Projects/Personal/Gitea/";
            contents = {
              http.sslCert = "${self}/secrets/certs/gitea-cert.pem";
              http.sslKey = "${self}/secrets/certs/gitea-key.pem";
            };
          }
        ];
      };
    };
}
