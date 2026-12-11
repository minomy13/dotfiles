{ pkgs, ... }:
{
  hm.home.packages = with pkgs; [
    vim
    obsidian
    wl-clipboard
    blender
    davinci-resolve
  ];
}
