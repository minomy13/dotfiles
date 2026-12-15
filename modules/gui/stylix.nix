{
  inputs,
  pkgs,
  lib,
  ...
}:
{
  imports = [ inputs.stylix.nixosModules.stylix ];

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
}
