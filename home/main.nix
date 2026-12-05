{
  config,
  ...
}:
{
  imports = [
    ./aux/git.nix
    ./de/cursor.nix
    ./pkg/vicinae/vicinae.nix
    ./pkg/1password.nix
    ./aux/ssh.nix
    ./de/swaync.nix
    ./de/swayosd/swayosd.nix
    ./pkg/ghostty.nix
  ];

  # Symlinks configs
  xdg.configFile = {
    # Niri
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/de/niri.kdl";
    # Wallpaper
    "wallpaper/wallpaper.jpg".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/de/wallpaper.jpg";
    # Starship
    "starship.toml".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/pkg/starship.toml";
    # Vicinae
    "vicinae/settings.json".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/pkg/vicinae/settings.json";
    # Ironbar
    "ironbar/config.yaml".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/de/ironbar/config.yaml";
    "ironbar/style.css".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/de/ironbar/style.css";
    # Ly
    "ly/blackhole.dur".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/de/ly/blackhole.dur";
  };
  
  # Dark mode
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  programs.home-manager.enable = true;
  home = {
    stateVersion = "26.05";
    username = "hei";
    homeDirectory = "/home/hei";
  };
}
