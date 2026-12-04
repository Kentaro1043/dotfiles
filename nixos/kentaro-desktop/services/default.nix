{
  inputs,
  pkgs,
  ...
}: {
  environment.etc."wivrn/config.json".text = builtins.toJSON {
    openvr-compat-path = "${pkgs.xrizer}/lib/xrizer";
  };

  imports = [
    ./udev.nix
  ];

  services = {
    blueman.enable = true;
    envfs.enable = true;
    tailscale.enable = true;
    wivrn = {
      enable = true;
      openFirewall = true;
      highPriority = true;
      steam.importOXRRuntimes = true;
    };
  };
}
