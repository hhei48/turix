{
  programs.hyprlock = {
    enable = true;
    # https://wiki.hypr.land/hypr-ecosystem/user/hyprlock/
    extraConfig = ''
      general{
        compositor_fade = true
        hide_cursor = true
        immediate_render = flase
      }

      animations {
          enabled = true
          bezier = linear, 1, 1, 0, 0
          animation = fadeIn, 1, 5, linear
          animation = fadeOut, 1, 5, linear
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
