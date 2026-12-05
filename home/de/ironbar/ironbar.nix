{
  config,
  ...
}:
{
  xdg.configFile = {
    "ironbar/config.yaml".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/ironbar/config.yaml";
    "ironbar/style.css".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/ironbar/style.css";
  };
}
