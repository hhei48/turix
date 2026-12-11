{
  inputs,
  config,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    # Terminal
    opencode
    gitui
    podman-tui
    distrobox
    helix
    nixfmt-tree
    # Apps
    zed-editor
    kicad
    freecad
    cambalache
    gitte
    antigravity-hub
    # Auxilary
    gcc
    zed-wakatime-ls
    python314
    uv
    wakatime-cli
    git
    podman
    podman-compose
  ];
}
