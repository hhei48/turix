{
  services.swaync = {
    enable = true;
    style = ''
      :root {
        border-radius: 16px !important;
        border: 2px solid #8CCFF0
      }
      .notification {
        margin: 2px -4px;
        padding: 8px 16px;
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
