{
  services.swaync = {
    enable = true;
    style = ''
      .notification {
        border-radius: 16px;
        margin: 2px -4px;
        padding: 8px 16px;
        border: solid;
        border-width: 2px;
        border-color: #8CCFF0;
        background-color: #282c34;
      }
    '';
    settings = {
      positionX = "right";
      positionY = "top";
      control-center-margin-top = 8;
      control-center-margin-bottom = 8;
      control-center-margin-right = 8;
      widgets = [
        "title"
        "dnd"
        "notifications"
      ];
    };
  };
}
