{
  programs.ghostty = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = true;
    settings = {
      gtk-titlebar = false;
      window-decoration = "none";
      confirm-close-surface = false;
    };
  };
}
