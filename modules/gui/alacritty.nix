{ lib, ... }:
{
  hm.programs.alacritty = {
    enable = true;
    settings = {
      font = {
        normal = {
          family = lib.mkForce "JetBrainsMonoNF";
          style = "Regular";
        };
      };
      window = {
        padding = {
          x = 8;
          y = 5;
        };
        dynamic_padding = true;
        opacity = lib.mkForce 0.9;
      };
    };
  };
}
