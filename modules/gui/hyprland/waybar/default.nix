{ pkgs, ... }:
{
  hm.home.packages = with pkgs; [ pavucontrol ];

  hm.programs.waybar = {
    enable = true;
    style = builtins.readFile ./style.css;

    settings.main = {
      spacing = 12;
      position = "left";

      modules-left = [
        "image#flake"
        "hyprland/workspaces"
      ];

      modules-right = [
        "pulseaudio"
        "network"
        "cpu"
        "memory"
        "custom/cpu-temp"
        "custom/water-temp"
        "battery"
        "clock"
      ];

      # MODULES
      "image#flake" = {
        path = ./nix-snowflake-colours.svg;
        size = 18;
      };

      "hyprland/workspaces" = {
        all-outputs = true;
        format = "{name}";
      };

      pulseaudio = {
        format = "\n{volume}";
        format-muted = "\nXX";
        justify = "center";
        on-click = "pavucontrol";
      };

      network = {
        interface = "wld0";
        format-wifi = "\n{signalStrength}";
        format-ethernet = "";
        format-disconnected = "\nXX";
        tooltip-format-wifi = "{essid} ({signalStrength}%)  ";
        tooltip-format-ethernet = "{ifname}  ";
        tooltip-format-disconnected = "Disconnected";
        justify = "center";
      };

      cpu = {
        format = "\n{:02.0f}";
        justify = "center";
      };

      memory = {
        format = "\n{}";
        justify = "center";
      };

      "custom/cpu-temp" = {
        format = "\n{text}";
        tooltip = false;
        interval = 5;
        justify = "center";
        exec = pkgs.writeShellScript "fetch-cpu-temperature" ''
          ${pkgs.curl}/bin/curl http://127.0.0.1:27003/api/cpuTemp/clean --silent | ${pkgs.jq}/bin/jq -r '.data|round'
        '';
      };

      "custom/water-temp" = {
        format = "󰏈\n{text}";
        tooltip = false;
        interval = 5;
        justify = "center";
        exec = pkgs.writeShellScript "fetch-water-temperature" ''
          ${pkgs.curl}/bin/curl http://127.0.0.1:27003/api/devices/ --silent | ${pkgs.jq}/bin/jq -r '.devices | map(select(.Product == "iCUE LINK System Hub")) | .[] | .GetDevice | .devices | map(select(.name == "iCUE LINK XD6 ELITE LCD")) | .[] | .temperature | round'
        '';
      };

      battery = {
        format = "{icon}\n{capacity}";
        format-icons = {
          default = [
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
          charging = [ "󰂄" ];
        };
        justify = "center";
      };

      clock = {
        format = "{0:%H}\n{0:%M}";
        "tooltip-format" = "<tt><small>{calendar}</small></tt>";
        "calendar" = {
          "mode" = "year";
          "mode-mon-col" = 3;
          "weeks-pos" = "right";
          "first-day-of-week" = 1;
          "on-scroll" = 1;
          "on-click-right" = "mode";
          "format" = {
            "months" = "<span color='#ffead3'><b>{}</b></span>";
            "days" = "<span color='#ecc6d9'><b>{}</b></span>";
            "weeks" = "<span color='#99ffdd'><b>W{}</b></span>";
            "weekdays" = "<span color='#ffcc66'><b>{}</b></span>";
            "today" = "<span color='#ff6699'><b><u>{}</u></b></span>";
          };
        };
      };
    };
  };
}
