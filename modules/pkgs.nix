{ config, pkgs, lib, pkgs-unstable, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Services
  services.usbmuxd.enable = true;

  # Programs
  programs.firefox.enable = true;
  programs.fish.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  # System packages
  environment.systemPackages = with pkgs; [
    # Core utilities
    git
    wget
    unzip
    zip
    rsync
    ncdu
    usbutils
    kdePackages.kio
    kdePackages.kio-fuse
    kdePackages.kio-extras
    unrar
    dnsutils
    traceroute
    p7zip

    # Device / phone / filesystem helpers
    usbmuxd
    libimobiledevice
    gvfs
    mtpfs
    jmtpfs
    virtiofsd
    android-tools

    # Development / programming
    python3
    go
    gcc
    neovim
    vim
    lazarus
    openjdk21
    openjdk25
    # Terminal / TUI / shell tools
    btop
    fastfetch
    cava
    pipes-rs
    sl
    nyancat
    tty-clock
    
    # Desktop / Wayland / shell
    kitty
    rofi
    wl-clipboard
    cliphist
    wayland-protocols
    kdePackages.dolphin
    polkit_gnome
    kdePackages.qtsvg
    kdePackages.breeze
    qt6Packages.qt6ct
    
    # Media / internet / apps
    tauon
    telegram-desktop
    libreoffice-qt
    ffmpeg-full
    mpv
    qbittorrent
    obs-studio
    kdePackages.gwenview
    scanmem
    krita
    obsidian    
    inkscape    
    vesktop

    # Wine / Windows compatibility
  ] ++ [
    pkgs-unstable.winetricks
    pkgs-unstable.wineWow64Packages.staging
    pkgs-unstable.antigravity-cli
  ];
}
