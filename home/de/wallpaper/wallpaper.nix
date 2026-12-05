{
  config,
  ...
}:
{
  xdg.configFile."wallpaper/wallpaper.jpg".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/wallpaper/wallpaper.jpg";
}
