{
  config,
  ...
}:
{
  xdg.configFile."plymouth/black.png".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/aux/plymouth/black.png";
}
