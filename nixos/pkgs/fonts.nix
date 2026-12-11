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
      noto-fonts-cjk-sans # CJK, I like wenkai but its very wonkey for numbers and some english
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
