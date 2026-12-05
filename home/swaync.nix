{
  services.swaync = {
    enable = true;
    style = ''
      .notification {
        border-radius: 0px 12px 0px 16px;
        margin: 10px 4px;
        padding: 6px 12px;
        border: solid;
        border-width: 2px;
        border-color: #8CCFF0;
        background-color: #282c34;
      }
    '';
    settings = {
      positionX = "right";
      positionY = "top";
      # control-center-margin-top = 8;
      # control-center-margin-bottom = 8;
      # control-center-margin-right = 8;
      widgets = [
        "title"
        "dnd"
        "notifications"
      ];
    };
  };
}
