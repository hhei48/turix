{
  config,
  ...
}:
{
  xdg.configFile."helix/languages.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/pkg/helix/languages.toml";
  xdg.configFile."helix/config.toml".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/pkg/helix/config.toml";
}
