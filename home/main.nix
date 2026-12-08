{
  programs.home-manager.enable = true;

  # Force reactivcation
  # sudo systemctl restart home-manager-hei.service

  imports = [
    ./aux/git.nix
    ./aux/ssh.nix

    ./de/cursor.nix
    ./de/hyprlock.nix
    ./de/ironbar/ironbar.nix
    ./de/ly/ly.nix
    ./de/niri/niri.nix
    ./de/swaync.nix
    ./de/swayosd/swayosd.nix
    ./de/theme.nix
    ./de/wallpaper/wallpaper.nix

    ./pkg/1password.nix
    ./pkg/btop/btop.nix
    ./pkg/ghostty.nix
    ./pkg/helix/helix.nix
    ./pkg/starship/starship.nix
    ./pkg/vicinae/vicinae.nix
  ];

  home = {
    stateVersion = "26.05";
    username = "hei";
    homeDirectory = "/home/hei";
    backupFileExtension = ".backup";
  };
}
