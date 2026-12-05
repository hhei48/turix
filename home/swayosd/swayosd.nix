{
  config,
  ...
}:{
  services.swayosd = {
    enable = true;
    topMargin = 0.9;
    stylePath = "${./style.css}";
  };
}
