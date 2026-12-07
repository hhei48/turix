## Initial rebuild
It's pretty annoying but you only have to do once every install.
### Adding things to the default configuration
Make `git` and `helix available`
```nix
# /etc/nixos/configuration.nix
environment.systemPackages = with pkgs; [
	helix
	git
];
```
Enable Nix flakes 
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
Then rebuild the configuration
```sh
sudo nixos-rebuild switch
```
## After
Clone the turix git repo via https
```sh
git clone https://github.com/hhei48/turix.git
cd turix
```
Then replace the hardware configuration
```sh
cp -f /etc/nixos/hardware-configuration ./turix/hardware.nix
```
Then rebuild the configuration
```sh
sudo nixos-rebuild switch --flake .#earth
```

after rebuilding, it might say home manager failed to active, ignore TS, it is infact working. 

login 1password
enable 1p ssh integratioj
use ssh to clone
update the repo

add this guide to gh
remove the nixos rebuild line from rebuild sh
