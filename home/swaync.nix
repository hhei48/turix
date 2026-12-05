{
  services.swaync = {
    enable = true;

    style = ''
      .notification {
        border-radius: 12px;
        margin: 6px 12px;
        padding: 0;
        border: solid;
        border-width: 2px;
        border-color: #8CCFF0;
      }
    '';
    # 對應 ~/.config/swaync/config.json
    settings = {
      positionX = "right";
      positionY = "top";
      control-center-margin-top = 10;
      control-center-margin-bottom = 10;
      control-center-margin-right = 10;
      widgets = [
        "title"
        "dnd"
        "notifications"
      ];
    };
  };
}
