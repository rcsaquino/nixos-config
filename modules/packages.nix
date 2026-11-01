{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme # Icons for nautilus
    alacritty
    aria2
    bun
    catppuccin-cursors.mochaDark
    faugus-launcher
    fd # Pi Agent
    gcc
    gh
    gnumake
    go
    google-chrome
    hyperfine
    mangohud
    mpv
    nautilus
    nautilus-python # Nautilus "Open in Alacritty/Zed"
    nil # Zed Nix LSP
    nixd # Zed Nix LSP
    nixfmt # Zed Nix LSP
    nodejs_latest
    odin
    poppler-utils # pdfpp
    qimgv # Image viewer
    ripgrep # Pi Agent
    rustup
    stremio-linux-shell
    telegram-desktop
    uv
    vim
    vlang
    wl-clipboard # Pi Agent
    xwayland-satellite # Steam
    zed-editor
  ];
}
