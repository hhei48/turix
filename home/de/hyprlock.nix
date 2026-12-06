{
  programs.hyprlock = {
    enable = true;
    extraConfig = ''
      			background {
      				monitor =
      				path = /home/hei/.config/wallpaper/wallpaper.jpg
      				blur_passes = 2
      			}

      			general {
      			    no_fade_in = false
      			    grace = 0
      			    disable_loading_bar = false
      			    immediate_render = false
      			}

      			input-field {
      			    monitor =
      			    size = 330, 60
      			    outline_thickness = 2
      			    dots_size = 0.2
      			    dots_spacing = 0.3
      			    dots_center = true
      			    outer_color = rgba(8CCFF0FF)
      			    inner_color = rgba(282C34FF)
      			    check_color = rgba(00FF00FF)
      			    failed_color = rgba(FF0000FF)
      			    dots_color = rgba(FFFFFFFF)
      			    font_color = rgb(FFFFFFFF)
      			    fade_on_empty = false
      			    font_family = Inter Nerd Font Display
      			    placeholder_text = <i><span foreground="##ffffff99"></span></i>
      			    hide_input = false
      			    position = 0, 0
      			    halign = center
      			    valign = center
      			}
      		'';
  };
}
