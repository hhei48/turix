{config,...}:{
  xdg.configFile = {
    "niri/config.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/main.kdl";
      "niri/keys.kdl".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/keys.kdl";
        "niri/settings.kdl".source =
          config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/settings.kdl";
          "niri/style.kdl".source =
            config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/style.kdl";
  };
}
