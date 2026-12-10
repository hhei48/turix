{
  # Dark mode
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  # Remove default close button
  dconf.settings."org/gnome/desktop/wm/preferences".button-layout = "";

  # GTK change font to Inter
  gtk = {
    gtk4.extraCss = ''
      * {
        font-family: "Inter Nerd Font", sans-serif;
      }
    '';
    font = {
      name = "Inter Nerd Font";
      size = 11;
    };
  };
}
