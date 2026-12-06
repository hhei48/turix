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

  boot = {
    plymouth = {
      enable = true;
      theme = "solar";
    };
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
