{
  config,
  ...
}:
{
  imports = [
    ./git.nix
    ./cursor.nix
    ./vicinae/vicinae.nix
    ./1password.nix
    ./ssh.nix
    ./swaync.nix
    ./swayosd/swayosd.nix
  ];

  # Symlinks configs
  xdg.configFile = {
    # Niri
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/niri.kdl";
    # Wallpaper
    "wallpaper/wallpaper.jpg".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/wallpaper.jpg";
    # Starship
    "starship.toml".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/starship.toml";
    # Vicinae
    "vicinae/settings.json".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/vicinae/settings.json";
    # Ironbar
    "ironbar/config.yaml".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/ironbar/config.yaml";
    "ironbar/style.css".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/ironbar/style.css";
    # Ly
    "ly/blackhole.dur".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/ly/blackhole.dur";
    # SwayOSD
    "swayosd/style.css".source = config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/turix/home/swayosd/style.css";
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
