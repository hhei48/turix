{
  config,
  vicinae,
  vicinae-extensions,
  ...
}:
{
  programs.vicinae = {
    enable = true;
    systemd = {
      enable = true;
      autoStart = true;
    };
  };

  xdg.configFile."vicinae/settings.json".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/turix/home/pkg/vicinae/settings.json";
}
