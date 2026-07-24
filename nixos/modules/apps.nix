{ pkgs, inputs, lib, ... }: {

  programs.zsh.enable = true;
  programs.dconf.enable = true;

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  programs.thunar.enable = true;
  programs.thunar.plugins = with pkgs; [
    thunar-archive-plugin
    thunar-volman
  ];

  services.gvfs.enable = true;
  services.tumbler.enable = true;
  services.udisks2.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    perl
    git
    kitty
    fastfetch
    neovim
    tree-sitter
    gcc
    fd
    ripgrep
    fzf
    nodejs
    lazygit
    onlyoffice-desktopeditors
    qt6Packages.qt6ct
    pkgs.adw-gtk3
    pkgs.nwg-look
    cava
    btop
    yazi
    pkgs.fetch
    pkgs.spotify
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-autocomplete
    zip
    unzip
    unrar
    starship
    mpv
    qbittorrent
    file-roller
    imv
    gsettings-desktop-schemas
    glib
    vivaldi
    vesktop
    obsidian
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  environment.sessionVariables = {
    XDG_DATA_DIRS = [ "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" ];
  };

}
