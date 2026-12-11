{ pkgs, ... }:
{
  hm.home.file.".kube/config.tpl".source = ./kubeconfig.yaml.tpl;

  hm.home.packages = with pkgs; [
    kubectl
    kubernetes-helm
    helmfile
    kubecolor
    k9s
  ];

  hm.programs.zsh = {
    shellAliases = {
      kubectl = "kubecolor";
    };

    initContent = ''
      compdef kubecolor=kubectl
    '';
  };
}
