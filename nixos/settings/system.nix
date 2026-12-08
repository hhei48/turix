{
  inputs,
  config,
  pkgs,
  ...
}:
{
  nix = {
    package = pkgs.nixVersions.latest;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Silent boot
  boot = {
    consoleLogLevel = 3;
    initrd.kernelModules = [ "i915" ];
    initrd.availableKernelModules = [ "i915" ];
    kernelParams = [
      "quiet"
      "splash"
      "i915.fastboot=1"
      "plymouth.use-simpledrm=1"
      "plymouth.debug"
      "rd.udev.log_level=3"
      "boot.shell_on_fail"
      "rd.systemd.show_status=auto"
    ];
  };

  # Plymouth
  boot.plymouth = {
    enable = true;
    theme = "pixels";
    logo = ../../home/aux/plymouth.png;
    themePackages = with pkgs; [
      (adi1090x-plymouth-themes.override {
        selected_themes = [ "pixels" ];
      })
    ];
  };

  # systemd bootloader
  boot.loader = {
    timeout = 0; # Hide unless key press
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  # Linux kernel version
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Time & Locale
  time.timeZone = "Asia/Hong_Kong";
  i18n.defaultLocale = "en_HK.UTF-8";

  # User
  users.users."hei" = {
    isNormalUser = true;
    description = "hei";
    extraGroups = [
      "networkmanager"
      "wheel"
      "podman"
    ];
    # Set the password with passwd
  };

  # ZRam
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 26;
  };

  # No sleep, No hibernate
  systemd.sleep.settings.Sleep = {
    AllowHibernation = "no";
    AllowHybridSleep = "no";
    AllowSuspend = "no";
    AllowSuspendThenHibernate = "no";
  };
}
