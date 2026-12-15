{ pkgs, ... }:
{
  hm.programs.rofi = {
    enable = true;
    settings = {
      show-icons = true;
      modes = [ "drun" ];
    };
    plugins = [ pkgs.rofi-calc ];
  };
}
