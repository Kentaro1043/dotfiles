{...}: {
  programs = {
    alvr = {
      enable = true;
      openFirewall = true;
    };
    hyprland.enable = true;
    nix-ld.enable = true;
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
    steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };
    wireshark = {
      enable = true;
      dumpcap.enable = true;
      usbmon.enable = true;
    };
  };
}
