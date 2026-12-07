{
  programs.home-manager.enable = true;

  imports = [
    ./aux/git.nix
    ./de/cursor.nix
    ./de/theme.nix
    ./pkg/helix/helix.nix
    ./pkg/vicinae/vicinae.nix
    ./pkg/1password.nix
    ./aux/ssh.nix
    ./de/swaync.nix
    ./de/swayosd/swayosd.nix
    ./de/hyprlock.nix
    ./pkg/ghostty.nix
    ./pkg/btop/btop.nix
    ./de/niri/niri.nix
    ./de/wallpaper/wallpaper.nix
    ./pkg/starship/starship.nix
    ./de/ironbar/ironbar.nix
    ./de/ly/ly.nix
  ];

  home = {
    stateVersion = "26.05";
    username = "hei";
    homeDirectory = "/home/hei";
  };
}
