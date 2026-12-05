# dotfiles (NixOS)

NixOS + home-manager, no flakes. Sources are pinned with [npins](https://github.com/andir/npins).

```
default.nix          entry point: one attribute per host
npins/               pinned nixpkgs (nixos-unstable), home-manager, nixos-hardware, disko
modules/             option modules imported by both NixOS and home-manager
hosts/common.nix     system config shared by all hosts
hosts/<host>/        default.nix (system), home.nix (user), hardware.nix
home/                home-manager config shared by all hosts
```

## Installing

Disk layout lives in `modules/disk-layout.nix` ([disko](https://github.com/nix-community/disko)).
From a NixOS unstable ISO:

```
nix-shell -p git
git clone https://github.com/aperez/dotfiles && cd dotfiles
# new host only: add hosts/<host>/ and an entry in default.nix, then
sudo nixos-generate-config --no-filesystems --show-hardware-config > hosts/<host>/hardware.nix
nix-build -A <host>.config.system.build.diskoScript && sudo ./result   # wipes the disk
sudo nixos-install --file . --attr <host>
sudo nixos-enter --root /mnt -c 'passwd aperez'
```

## Usage

```
sudo nixos-rebuild switch --file . --attr $(hostname)   # fish abbreviation: rebuild
npins update                                            # bump pins, then commit sources.json
```

## Per-project environments

Put a `shell.nix` and an `.envrc` containing `use nix` in the project; direnv
loads it on `cd`. `<nixpkgs>` resolves to the system's pinned nixpkgs.
