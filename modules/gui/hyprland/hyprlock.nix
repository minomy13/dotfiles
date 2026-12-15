{ ... }:
{
  hm.programs.hyprlock = {
    enable = true;
    settings = {
      input-field = {
        valign = "bottom";
        position = "0, 180";
      };
      label = [
        {
          text = "$TIME12";
          font_size = 100;
          valign = "top";
          position = "0, -330";
        }
        {
          text = "cmd[update:1000] echo -e \"$(LC_TIME=en_US.UTF-8 date +\"%A, %B %d\")\"";
          font_size = 30;
          valign = "top";
          position = "0, -490";
        }
      ];
    };
  };
}
