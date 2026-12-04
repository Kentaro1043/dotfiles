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
      dwindle.preserve_split = true;
      xwayland.force_zero_scaling = true;
      workspace = [
        "1, monitor:desc:BNQ BenQ EL2870U 31L01911SL0, default:true"
        "2, monitor:desc:LG Electronics 27EN43 SerialNumber, default:true"
      ];
      windowrule = ["maximize on, match:class ^(herdr-app)$"];

      bind =
        [
          "$mod, Q, exec, kitty"
          "$mod, H, exec, herdr-app"
          "$mod, C, killactive"
          "$mod, M, exit"
          "$mod, E, exec, thunar"
          "$mod, V, togglefloating"
          "$mod, R, exec, rofi -show drun"
          "$mod, P, pseudo"
          "$mod, J, layoutmsg, togglesplit"
          "$mod, left, movefocus, l"
          "$mod, right, movefocus, r"
          "$mod, up, movefocus, u"
          "$mod, down, movefocus, d"
          "$mod, S, togglespecialworkspace, magic"
          "$mod SHIFT, S, movetoworkspace, special:magic"
          "$mod, mouse_down, workspace, e+1"
          "$mod, mouse_up, workspace, e-1"
        ]
        ++ (builtins.concatLists (builtins.genList (i: let
            workspace = toString (i + 1);
            key =
              if i == 9
              then "0"
              else workspace;
          in [
            "$mod, ${key}, workspace, ${workspace}"
            "$mod SHIFT, ${key}, movetoworkspace, ${workspace}"
          ])
          10));

      bindm = [
        "$mod, mouse:272, movewindow"
        "$mod, mouse:273, resizewindow"
      ];

      bindel = [
        ", XF86AudioRaiseVolume, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
        ", XF86AudioLowerVolume, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume @DEFAULT_AUDIO_SINK@ 5%-"
      ];
      bindl = [
        ", XF86AudioMute, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SINK@ toggle"
        ", XF86AudioMicMute, exec, ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
      ];

      exec-once = [
        ''${lib.getExe pkgs.mpvpaper} -o "no-audio loop" "*" /home/kentaro/Pictures/wallpaper.mp4''
        "fcitx5 -r -d"
        "mako"
        "waybar"
        "blueman-applet"
        "hyprctl dispatch focusmonitor 'desc:BNQ BenQ EL2870U 31L01911SL0'"
      ];
    };
  };

  programs = {
    waybar = {
      enable = true;
      style = ''
        @import url("${pkgs.waybar}/etc/xdg/waybar/style.css");

        * {
          font-family: "Noto Sans CJK JP", "Font Awesome 7 Free Solid", sans-serif;
        }
      '';
    };
    rofi.enable = true;
    kitty = {
      enable = true;
      font.name = "JetBrainsMono Nerd Font Mono";
      themeFile = "Dracula";
    };
  };

  services.mako = {
    enable = true;
    settings.default-timeout = 5000;
  };

  home.packages = [pkgs.thunar];
}
