{
  pkgs,
  ...
}:
{
  # Fonts
  fonts = {
    enableDefaultPackages = false;
    packages = with pkgs; [
      inter-nerdfont # Sans
      nerd-fonts.jetbrains-mono # Mono
      nerd-fonts.tinos # Serif
      lxgw-wenkai-tc # Traditional Chinese
      lxgw-wenkai # Simplified Chinese + Japanese + Korean
      whatsapp-emoji-font # Emoji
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
