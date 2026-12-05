{
  config,
  ...
}:
{
  xdg.configFile."ly/blackhole.dur".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/de/ly/blackhole.dur";
}
