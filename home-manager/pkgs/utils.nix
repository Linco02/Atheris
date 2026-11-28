{ pkgs, ... }:

{
  # Утиліти
  home.packages = with pkgs; [
    pear-desktop
    spotify
    telegram-desktop
    appimage-run
    vesktop
    deluge
    kdePackages.kdenlive
    gimp
    krita
    docker
    docker-compose
    qemu
    jstest-gtk
    # nwg-displays
    neohtop
    libreoffice
    xarchiver
    kdePackages.kcalc
    microfetch
    dunst
    grim
    slurp
    # tesseract
    translate-shell
    (tesseract.override { enableLanguages = [ "eng" "ukr" ]; })
    wl-clipboard
    jq
    wget
    htop
    unzip
    unrar
    sassc
    pavucontrol
    gnome-software
    # google-chrome

    gdk-pixbuf
    poppler
    ffmpegthumbnailer

    brightnessctl
    lm_sensors
    
    libnotify

    furmark

    obsidian

    android-tools
    wayvnc
    localsend

    clinfo
    libva-utils

    cava

    nodejs

    rustc
    cargo
    rustfmt
    clippy

    google-chrome

    amdgpu_top
    unigine-superposition

    claude-code
  ];
}
