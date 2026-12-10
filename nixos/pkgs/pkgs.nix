{
  inputs,
  config,
  pkgs,
  ...
}:

{
  # Software
  nixpkgs.config.allowUnfree = true;

  # Packages
  environment.systemPackages = with pkgs; [
    # Terminal
    btop
    yazi
    fzf
    zoxide
    bluetui
    ffmpeg
    systemctl-tui
    fastfetch
    gdu
    nvtopPackages.intel
    yt-dlp
    bat
    inputs.umpire.packages.${pkgs.stdenv.hostPlatform.system}.default
    eza
    broot
    rclone
    # Apps
    ghostty
    proton-vpn
    obsidian
    osu-lazer-bin
    obs-studio
    chromium
    nautilus
    localsend
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta
    celluloid
    onlyoffice-desktopeditors
    evince
    junction
    gnome-clocks
    baobab # GNOME's gdu
    resources
    gradia
    kasasa
    sniffnet
    # Auxilary
    brightnessctl
    swaybg
    ironbar
    swayosd
    bibata-cursors
    hyprlock
    wl-clipboard
    libnotify
    starship
    pciutils
    adwaita-icon-theme
  ];
}
