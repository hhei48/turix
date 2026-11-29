{ inputs, config, pkgs, ... }:

{
  nix = {
    package = pkgs.nixVersions.latest;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Linux kernel version
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Time & Locale
  time.timeZone = "Asia/Hong_Kong";
  i18n.defaultLocale = "en_HK.UTF-8";

  # User
  users.users."hei" = {
    isNormalUser = true;
    description = "hei";
    extraGroups = [ "networkmanager" "wheel" "podman" ];
    # Set the password with passwd
  };

  # Ly display manager
  services.displayManager.ly = {
    enable = true;
    # config reference: github.com/fairyglade/ly/res/config.lua
    settings = {
      animation = "gameoflife";
      restart_key = "null";
      hide_borders = "true";
      corner_bottom_left = "";
      corner_bottom_right = "";
      corner_top_left = "shutdown,password";
      corner_top_right = "britdown,britup";
      brightness_down_key = "F5";
      brightness_up_key = "F6";
      show_password_key = "F2";
      # :hs: can't find a good color combination
      # colormix_col1 = "0x00023E8A";
      # colormix_col2 = "0x000000FF";
      # colormix_col3 = "0x00FFFFFF";
      clear_password = "true";
    };
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true; # Creates a symlink from docker to podman
    defaultNetwork.settings.dns_enabled = true; # Required for containers under podman-compose to be able to talk to each other.
  };

  # Networking
  networking = {
    networkmanager = {
      enable = true;
      # wifi.powersave = false;
    };
    hostName = "earth";
    useDHCP = false; # Prevent conflict with network manager
  };
}
