{
  inputs,
  config,
  pkgs,
  ...
}:

{
  # External disk detection
  services.udisks2.enable = true;
  services.gvfs.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # For ironbar battery status
  services.upower.enable = true;

  # Disable SSH
  services.openssh.enable = false;

  # DConf
  programs.dconf.enable = true;

  # Networking
  networking = {
    networkmanager.enable = true;
    hostName = "earth";
    useDHCP = false; # Prevent conflict with network manager
    firewall.enable = true;
  };

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
}
