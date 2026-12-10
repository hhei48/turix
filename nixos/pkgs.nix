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
      inter-nerdfont
      nerd-fonts.jetbrains-mono
      nerd-fonts.tinos
      whatsapp-emoji-font
      # noto-fonts-cjk-sans
      lxgw-wenkai-tc
      lxgw-wenkai
    ];
    fontconfig = {
      defaultFonts = {
        serif = [ "Tinos Nerd Font" ];
        sansSerif = [ "Inter Nerd Font" ];
        monospace = [ "JetBrainsMono Nerd Font Mono" ];
        emoji = [ "WhatsApp Emoji" ];
      };
    };
  };
}
