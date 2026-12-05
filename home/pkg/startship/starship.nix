{
  config,
  ...
}:
{
  xdg.configFile."starship.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/pkg/starship/starship.toml";
}
