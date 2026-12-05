{
  config,
  ...
}:{
  services.swayosd = {
    enable = true;
    topMargin = 0.5;
    stylePath = "${config.home.homeDirectory}/.config/swayosd/style.css";
  };
}
