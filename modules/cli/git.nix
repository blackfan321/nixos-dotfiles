{
  flake.homeModules.git =
    { self, pkgs, ... }:
    let
      personal = import "${self}/secrets/git/personal.nix";
    in
    {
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
          '';
        };

        includes = [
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
