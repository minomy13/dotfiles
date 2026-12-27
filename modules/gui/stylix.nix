{
  inputs,
  pkgs,
  lib,
  config,
  ...
}:
{
  imports = [ inputs.stylix.nixosModules.stylix ];

  options = {
    theme.catppuccin-mocha.enable = lib.mkEnableOption "Enable global Catppuccin Mocha theme";
  };

  config = lib.mkIf config.theme.catppuccin-mocha.enable {
    stylix = {
      enable = true;
      base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";

      targets = {
        nixvim.colors.enable = false;
      };
    };

    hm.stylix.targets = {
      librewolf.profileNames = [ "default" ];
    };

    programs.nixvim.colorschemes = {
      dracula.enable = lib.mkForce false;
      catppuccin.enable = true;
    };

    hm.programs.waybar.style = lib.mkAfter ''
      .modules-left #workspaces button.focused,
      .modules-left #workspaces button.active {
        border-bottom: 3px solid transparent;
      }
    '';
  };
}
