{
  config,
  pkgs,
  ...
}: {
  home.file = {
    ".latexmkrc".source = ./.latexmkrc;

    ".clang-format".source = ./.clang-format;

    # online-judge-tools
    "${
      if pkgs.stdenv.isDarwin
      then "Library/Application Support"
      else ".config"
    }/online-judge-tools/prepare.config.toml".source =
      ./oj/prepare.config.toml;
    "${
      if pkgs.stdenv.isDarwin
      then "Library/Application Support"
      else ".config"
    }/online-judge-tools/template/main.cpp".source =
      ./oj/main.cpp;

    # gnuradio
    ".config/gnuradio/config.conf".source = ./gnuradio/config.conf;

    # Neovim
    ".config/nvim".source =
      config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/source/repos/github.com/Kentaro1043/dotfiles/home-manager/files/nvim";

    # Ghostty
    ".config/ghostty/config".source = ./ghostty/config;
  };
}
