{
  flake.homeModules.k8s =
    { pkgs, config, ... }:
    {
      home.packages = with pkgs; [
        kubectl
        kubelogin-oidc
        kubectx # kubens, kubectx
      ];

      programs.kubecolor = {
        enable = true;
        package = pkgs.kubecolor;

        enableZshIntegration = true;
        enableAlias = true;
      };

      programs.zsh.shellAliases = {
        k = "kubectl";
        ktx = "kubectx";
        kns = "kubens";
      };

      # tell kubectl to follow XDG Base Directory
      home.sessionVariables = {
        KUBECONFIG = "${config.xdg.configHome}/kube/config";
        KUBECACHEDIR = "${config.xdg.cacheHome}/kube";
      };
    };
}
