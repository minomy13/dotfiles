{ pkgs, ... }:
{
  hm.home.packages = with pkgs; [
    vim
    obsidian
    wl-clipboard
    blender
    adwaita-icon-theme
  ];

  hm.programs.btop.enable = true;
}
