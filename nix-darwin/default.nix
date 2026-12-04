{
  inputs,
  pkgs,
  ...
}: let
  noto-fonts-cjk-sans-static = pkgs.noto-fonts-cjk-sans.override {
    static = true;
  };
  noto-fonts-cjk-serif-static = pkgs.noto-fonts-cjk-serif.override {
    static = true;
  };
in {
  nix.enable = false;

  determinateNix.customSettings = {
    # extra-experimental-features = [ "external-builders" ];
    # external-builders = ''[{"systems":["aarch64-linux","x86_64-linux"],"program":"/usr/local/bin/determinate-nixd","args":["builder"]}]'';
    extra-substituters = [
      "https://cache.numtide.com"
      "https://hermes-agent.cachix.org"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "hermes-agent.cachix.org-1:jN3pjR50Mxi4SESKC/FIMNM6/LCosvPk2VUwzVvebzU="
    ];
    trusted-users = ["root" "kentaro"];
  };

  system = {
    stateVersion = "5";

    primaryUser = "kentaro";

    defaults = {
      dock = {
        autohide = false;
        show-recents = false;
        orientation = "bottom";
      };

      NSGlobalDomain.AppleShowAllExtensions = true;

      finder = {
        AppleShowAllExtensions = true;
        FXEnableExtensionChangeWarning = false;
        FXPreferredViewStyle = "clmv";
        FXRemoveOldTrashItems = true;
        NewWindowTarget = "Home";
        ShowPathbar = true;
        ShowStatusBar = true;
      };
    };
  };

  environment = {
    shells = with pkgs; [
      zsh
      bashInteractive
    ];
    systemPackages = [
      pkgs.unstable.ardour
      pkgs.unstable.vscodium
      # inputs.hermes-agent.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };

  programs = {
    zsh = {
      enable = true;
    };
  };

  users.users.kentaro = {
    shell = pkgs.zsh;
  };

  fonts.packages = with pkgs; [
    powerline-fonts
    noto-fonts
    noto-fonts-cjk-sans-static
    noto-fonts-cjk-serif-static
    nerd-fonts.jetbrains-mono
    biz-ud-gothic
  ];

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = false;
    };
    taps = [
      "gcenx/wine"
      "Sikarugir-App/sikarugir"
    ];
    brews = [
      "openvpn"
    ];
    casks = [
      "discord"
      "box-drive"
      "libreoffice"
      "temurin@17"
      "slack"
      "unity-hub"
      "vlc"
      "tailscale-app"
      "microsoft-office"
      "notion"
      "firefox"
      "postman"
      "wireshark-app"
      "lens"
      "gimp"
      "utm"
      "steam"
      "Sikarugir-App/sikarugir/sikarugir"
      "minecraft"
      "cubicsdr"
      "warp"
      "flrig"
      "fldigi"
      "obs"
      "blackhole-2ch"
      "blackhole-16ch"
      "blackhole-64ch"
      "vb-cable"
      "virtualbox"
      "balenaetcher"
      "teamviewer"
      "affinity"
      "azookey"
      "zen"
      "rekordbox"
      "ghostty"
      "cmux"
      "cyberduck"
      "dbeaver-community"
      "medis"
      "pycharm"
      "krita"
      "ollama-app"
      "tablecruncher"
      "rustdesk"
      "zotero"
      "freelens"
      "ungoogled-chromium"
      "rancher"
      "warp"
      "zed"
      "raspberry-pi-imager"
      "audacity"
      "claude"
      "codex-app"
      "opencode-desktop"
      "brave-browser"
      "github"
      "joplin"
      "spotify"
      "t3-code"
      "tigervnc"
      "herdr-app"
      "netnewswire"
      "paseo"
      "zettlr"
      "intellij-idea"
    ];
  };
}
