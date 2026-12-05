{
  config,
  ...
}:{
  services.swayosd = {
    enable = true;
    topMargin = 0.9;
    # stylePath = "${config.home.homeDirectory}/.config/swayosd/style.css";
    stylePath = ./style.css;
  };
}
