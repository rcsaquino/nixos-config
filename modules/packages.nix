{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme # Icons for nautilus
    alacritty
    aria2
    bun
    cargo # Rust
    catppuccin-cursors.mochaDark
    clippy # Rust
    discord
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
    obsidian
    odin
    poppler-utils # pdfpp
    qimgv # Image viewer
    ripgrep # Pi Agent
    rustc # Rust
    rustfmt # Rust
    stremio-linux-shell
    telegram-desktop
    upscayl
    uv
    vim
    vlang
    wl-clipboard # Pi Agent
    xwayland-satellite # Steam
    zed-editor
    zoom-us
  ];
}
