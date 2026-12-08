### Update a specific flake
```bash
nix flake update <NAME>
```

### Garbage collection (only keep 1 generation)
```bash
nh clean all
```

## Nix store optimization
```bash
nix-store --optimise
```

## Formatting
```bash
treefmt
```

## Check package directory
```sh
nix path-info nixpkgs#PACKAGE
```
## Check boot stuff
```sh
sudo bootctl status 
```
