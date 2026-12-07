{
  config,
  ...
}:
{
  xdg.configFile."btop/btop.conf".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/pkg/btop/btop.toml";
}
