{
  pkgs,
  lib,
  ...
}:
lib.mkIf pkgs.stdenv.isLinux {
  xdg.configFile."niri/config.kdl".source = ./niri.kdl;

  programs.kitty = {
    enable = true;
    font.name = "JetBrainsMono Nerd Font Mono";
    themeFile = "Dracula";
  };

  programs.noctalia.enable = true;

  home.packages = with pkgs; [
    brightnessctl
    playerctl
    thunar
    xwayland-satellite
  ];
}
