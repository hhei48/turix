{
  inputs,
  config,
  pkgs,
  ...
}:

{
  # Podman
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  # Btop, enable root owner to detect GPU
  security.wrappers.btop = {
    owner = "root";
    group = "root";
    capabilities = "cap_perfmon+ep";
    source = "${pkgs.btop}/bin/btop";
  };

  # Nix Helper
  programs.nh = {
    enable = true;
    flake = "/home/hei/turix";
    # nh clean all
    # Only 1 previous configuration remains
    clean.enable = true;
    clean.extraArgs = "--keep 7";
  };

  # Niri
  programs.niri.enable = true;

  # 1Password
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "hei" ];
  };

  # Ly display manager
  services.displayManager.ly = {
    enable = true;
    # config reference: github.com/fairyglade/ly/res/config.lua
    settings = {
      animation = "dur_file";
      dur_file_path = "/home/hei/.config/ly/blackhole.dur";
      full_color = "true";
      restart_key = "null";
      hide_borders = "true";
      corner_bottom_left = "";
      corner_bottom_right = "";
      corner_top_left = "shutdown,password";
      corner_top_right = "britup,britdown";
      show_password_key = "F2";
      clear_password = "true";
    };
  };
}
