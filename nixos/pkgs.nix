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
    gnome-clocks
    baobab # GNOME's gdu
    resources
    gradia
    kasasa
    sniffnet
    # Auxilary
    brightnessctl
    gcc
    swaybg
    ironbar
    swayosd
    bibata-cursors
    zed-wakatime-ls
    wakatime-cli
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

  # Fonts
  fonts = {
    enableDefaultPackages = false;
    packages = with pkgs; [
      inter-nerdfont # Sans
      nerd-fonts.jetbrains-mono # Mono
      nerd-fonts.tinos # Serif
      lxgw-wenkai-tc # Traditional Chinese
      lxgw-wenkai # Simplified Chinese + Japanese + Korean
      whatsapp-emoji-font # Emoji
    ];
    fontconfig = {
      defaultFonts = {
        serif = [
          "Tinos Nerd Font"
          # "LXGW WenKai TC"
          # "LXGW WenKai"
        ];
        sansSerif = [
          "Inter Nerd Font"
          # "LXGW WenKai TC"
          # "LXGW WenKai"
        ];
        monospace = [
          "JetBrainsMono Nerd Font Mono"
          # "LXGW WenKai TC"
          # "LXGW WenKai"
        ];
        emoji = [
          "WhatsApp Emoji"
        ];
      };
    };
  };
}
