{ config, pkgs, inputs, ... }:

let
  background-package = pkgs.stdenvNoCC.mkDerivation {
    name = "background-image";
    src = ./assets/rocket.png;
    dontUnpack = true;
    installPhase = ''
      cp $src $out
    '';
  };
in
{
  nixpkgs.config.allowUnfree = true;

  nixpkgs.config.permittedInsecurePackages = [
    "qtwebengine-5.15.19"
    "python3.12-pyqtwebengine-5.15.7"
  ];

  fonts.packages = with pkgs; [
    font-awesome
    powerline-fonts
    powerline-symbols
    nerd-fonts._0xproto
    nerd-fonts.droid-sans-mono
    material-icons
  ];
  
  services.flatpak.enable = true;
  services.flatpak.packages = [
      "com.modrinth.ModrinthApp"
      "com.protonvpn.www"
      "com.usebottles.bottles"
      "io.mrarm.mcpelauncher"
      "org.vinegarhq.Sober"
      "org.vinegarhq.Vinegar"
    ];
  services.flatpak.update.onActivation = true;
  services.flatpak.uninstallUnmanaged = true;


  environment.systemPackages = with pkgs; [

    # Browsers
    firefox
    chromium
    tor-browser

    # Editors & IDEs
    neovim
    vscode

    # Terminal emulators
    kitty
    alacritty

    # Gaming
    prismlauncher
    protonup-qt
    steam # managed via programs.steam, listed here for completeness
    r2modman
    wine
    winetricks

    # Virtualisation
    qemu
    libvirt
    virt-manager
    virt-viewer
    spice-vdagent
    virtiofsd

    # Networking & VPN
    proton-vpn-cli
    torsocks
    tor
    curl
    iproute2
    traceroute
    wget
    samba

    # Dev tools
    git  
    openjdk17-bootstrap
    github-desktop

    # Audio / Video
    pavucontrol
    alsa-utils
    vlc
    obs-studio
    droidcam

    # Wayland / compositor tools
    swaybg
    swayidle
    swaylock
    waybar
    wl-clipboard
    cliphist
    grim
    slurp
    grimblast
    xwayland-satellite
    fuzzel
    gammastep
    autotiling-rs

    # i3 / X11 tools
    rofi
    polybar
    nitrogen
    picom
    xss-lock
    dex
    i3-auto-layout

    # File management
    thunar
    xfce.mousepad
    gparted-full

    # Bluetooth
    bluez
    blueman

    # System utilities
    brightnessctl
    fastfetch
    home-manager
    bc
    android-tools
    flatpak
    scrcpy
    fuse
    fuse3
    libnotify
    networkmanagerapplet
    qbittorrent
    flameshot
    seahorse
    gnome-keyring
    xdg-desktop-portal-gnome

    # KDE / Qt
    kdePackages.qtmultimedia

    # Custom / flake inputs
    inputs.dms.packages.${pkgs.system}.default
    inputs.quickshell.packages.${pkgs.system}.default
    inputs.anifetch.packages.${pkgs.system}.default

    # Other
    dgop
    winboat
  ];
}
