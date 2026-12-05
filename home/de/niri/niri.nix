{ config, ... }: {
  xdg.configFile = {
    "niri/config.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/niri/main.kdl";
    "niri/keys.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/niri/keys.kdl";
    "niri/settings.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/niri/settings.kdl";
    "niri/style.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/niri/style.kdl";
  };
}
