{ inputs, config, pkgs, ... }:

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
  };

  # Niri
  programs.niri.enable = true;

  # 1Password
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "hei" ];
  };
}
