{
  services.swaync = {
    enable = true;
    style = ''
      .notification {
        border-radius: 12px;
        margin: 32px 64px;
        padding: 0;
        border: solid;
        border-width: 2px;
        border-color: #8CCFF0;
      }
    '';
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
