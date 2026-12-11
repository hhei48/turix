{
  pkgs,
  ...
}:
{
  # Fonts
  fonts = {
    packages = with pkgs; [
      inter-nerdfont # Sans
      nerd-fonts.jetbrains-mono # Mono
      nerd-fonts.tinos # Serif
      lxgw-wenkai-tc # Traditional Chinese
      lxgw-wenkai # Simplified Chinese + Japanese + Korean
      whatsapp-emoji-font # Emoji
      # > Default fonts
      # dejavu-fonts
      # gyre-fonts
      # liberation-fonts
      # noto-fonts-cjk-serif
      # noto-fonts-color-emoji
      # noto-fonts-chk-sans
      # unifont
    ];
    fontconfig = {
      defaultFonts = {
        serif = [ "Tinos Nerd Font" ];
        sansSerif = [ "Inter Nerd Font" ];
        monospace = [ "JetBrainsMono Nerd Font Mono" ];
        emoji = [ "WhatsApp Emoji" ];
      };
    };
  };
}
