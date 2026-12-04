{
  pkgs,
  lib,
  ...
}:
lib.mkIf pkgs.stdenv.isLinux {
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "hyprlang";
    systemd.enable = true;

    settings = {
      "$mod" = "SUPER";
      input.kb_layout = "jp";
      workspace = [
        "1, monitor:desc:BNQ BenQ EL2870U 31L01911SL0, default:true"
        "2, monitor:desc:LG Electronics 27EN43 SerialNumber, default:true"
      ];

      bind =
        [
          "$mod, Return, exec, kitty"
          "$mod, D, exec, rofi -show drun"
          "$mod, Q, killactive"
          "$mod, M, exit"
        ]
        ++ (builtins.concatLists (builtins.genList (i: let
            workspace = toString (i + 1);
          in [
            "$mod, ${workspace}, workspace, ${workspace}"
            "$mod SHIFT, ${workspace}, movetoworkspace, ${workspace}"
          ])
          9));

      bindel = [
        ", XF86AudioRaiseVolume, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ];
      bindl = [
        ", XF86AudioMute, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ", XF86AudioMicMute, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ];

      exec-once = [
        "fcitx5 -r -d"
        "waybar"
        "blueman-applet"
        "hyprctl dispatch focusmonitor 'desc:BNQ BenQ EL2870U 31L01911SL0'"
      ];
    };
  };

  programs = {
    waybar.enable = true;
    rofi.enable = true;
    kitty.enable = true;
  };
}
