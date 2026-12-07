{
  inputs,
  config,
  pkgs,
  ...
}:

{
  # Software
  nixpkgs.config.allowUnfree = true;

  # Fonts
  fonts.packages = with pkgs; [
    inter-nerdfont
    nerd-fonts.jetbrains-mono
    nerd-fonts.tinos
  ];

  # Packages
  environment.systemPackages = with pkgs; [
    # Terminal
    helix
    btop
    opencode
    yazi
    fzf
    zoxide
    bluetui
    ffmpeg
    gitui
    systemctl-tui
    podman-tui
    fastfetch
    gdu
    nvtopPackages.intel
    nixfmt-tree
    yt-dlp
    bat
    inputs.umpire.packages.${pkgs.stdenv.hostPlatform.system}.default
    eza
    broot
    rclone
    distrobox
    antigravity-cli
    # Apps
    ghostty
    zed-editor
    proton-vpn
    kicad
    freecad
    cambalache
    obsidian
    osu-lazer-bin
    gitte
    obs-studio
    chromium
    nautilus
    localsend
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta
    celluloid
    antigravity-hub
    opencode-desktop
    onlyoffice-desktopeditors
    evince
    junction
    gnome-font-viewer
    gnome-clocks
    gnome-calculator
    baobab # GNOME's gdu
    resources
    gradia
    kasana
    sniffnet
    # Auxilary
    brightnessctl
    gcc
    swaybg
    ironbar
    swayosd
    bibata-cursors
    hyprlock
    wl-clipboard
    libnotify
    starship
    git
    pciutils
    podman
    podman-compose
    adwaita-icon-theme
  ];
}
