{ pkgs, ... }:
{
  hm.home.packages = with pkgs; [
    vim
    obsidian
    wl-clipboard
    blender

    kubectl
    kubernetes-helm
    helmfile
    kubecolor

    davinci-resolve
  ];
}
