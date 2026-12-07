# NixOS Initial Setup Guide
It's pretty annoying, but you only have to do it once for each install.

Make `git` and `helix` available:
```nix
# /etc/nixos/configuration.nix
environment.systemPackages = with pkgs; [
	helix
	git
];
```
Enable Nix flakes: 
```nix
# /etc/nixos/configuration.nix
nix = {
    package = pkgs.nixVersions.latest;
    settings.experimental-features = [
	    "nix-command"
	    "flakes"
    ];
};
```
Rebuild the configuration from `/etc/nixos/configuration.nix`:
```sh
sudo nixos-rebuild switch
```
Clone `hhei48/turix` git repo via HTTPS:
```sh
git clone https://github.com/hhei48/turix.git
```
Replace `hhei48/turix`'s hardware configuration with your current machine's:
```sh
cp -f /etc/nixos/hardware-configuration ~/turix/hardware.nix
```
Rebuild the configuration from `turix` with flakes enabled:
```sh
sudo nixos-rebuild switch --flake ~/turix#earth
```
Rebuilding takes ~10 minutes on a mid-speced modern laptop.

> [!NOTE]
> After rebuilding, `nixos-rebuild` might say home manager failed to active. You can safely ignore this, home manager is working fine. 

Restart your machine:
```sh
sudo reboot now
```

If everything is working after the restart, login the 1Password desktop app, and enable the SSH agent integration. 

Move `~/turix` to `~/Downloads/turix` as a backup:
```sh
mkdir ~/Downloads
mv ~/turix ~/Downloads/turix
```
SSH clone `hhei48/turix`:
```sh
git clone git@github.com:hhei48/turix
```
Replace `hardware.nix` with `/etc/nixos/hardware-configuration.nix`
```sh
cp -f /etc/nixos/hardware-configuration ./turix/hardware.nix
```
Rebuild the configuration:
```sh
reb
```
