{
  config,
  vicinae,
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
    config.lib.file.mkOutOfStoreSymlink "${confi.home.homeDirectory}/turix/home/pkg/vicinae/settings.json";
}
