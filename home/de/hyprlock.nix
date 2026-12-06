{
  programs.hyprlock = {
    enable = true;
    # https://wiki.hypr.land/hypr-ecosystem/user/hyprlock/
    extraConfig = ''
      general{
        compositor_fade = true
        hide_cursor = true
      }

      animations {
          enabled = true
          bezier = easeIn, 0.32, 0, 0.67, 0
          bezier = easeOut, 0.33, 1, 0.68, 1
          bezier = easeInOut, 0.65, 0, 0.35, 1
          animation = fadeIn, 1, 10, easeInOut
          animation = fadeOut, 1, 10, easeInOut
      }
      			background {
      				monitor =
      				path = /home/hei/.config/wallpaper/wallpaper.jpg
      				blur_passes = 2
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
      			    font_color = rgba(FFFFFFFF)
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
