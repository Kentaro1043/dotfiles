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

      exec-once = [
        "waybar"
      ];
    };
  };

  programs = {
    waybar.enable = true;
    rofi.enable = true;
    kitty.enable = true;
  };
}
