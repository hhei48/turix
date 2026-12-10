{
  inputs,
  config,
  pkgs,
  ...
}:

{
  # Import other files
  imports = [
    ./hardware.nix
    ./settings/misc.nix
    ./pkgs/dev.nix
    ./pkgs/fonts.nix
    ./pkgs/pkgs.nix
    ./settings/programs.nix
    ./settings/shell.nix
    ./settings/system.nix
  ];

  # No no changing
  system.stateVersion = "26.05";
}
