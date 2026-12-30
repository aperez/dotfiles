# dotfiles (NixOS)

NixOS + home-manager, no flakes. Sources are pinned with [npins](https://github.com/andir/npins).

```
default.nix          entry point: one attribute per host
justfile             rebuild, update and install recipes (`just` lists them)
npins/               pinned nixpkgs (nixos-unstable), home-manager, nixos-hardware, disko
modules/             option modules imported by both NixOS and home-manager
hosts/common.nix     system config shared by all hosts
hosts/<host>/        default.nix (system), home.nix (user), hardware.nix
home/                home-manager config shared by all hosts; linux.nix is the Linux desktop
```

## Installing

Disk layout lives in `modules/disk-layout.nix` ([disko](https://github.com/nix-community/disko)).
From a NixOS unstable ISO:

```
nix-shell -p git just
git clone https://github.com/aperez/dotfiles && cd dotfiles
# new host only: add hosts/<host>/ and an entry in default.nix, then
just hardware <host>    # writes hosts/<host>/hardware.nix
just partition <host>   # wipes the disk; check lsblk first
just install <host>
```

`partition` and `install` refuse to run outside the installer ISO.

## Usage

```
just rebuild   # switch to this host's config
just update    # bump pins, then commit sources.json
```

## Per-project environments

Put a `shell.nix` and an `.envrc` containing `use nix` in the project; direnv
loads it on `cd`. `<nixpkgs>` resolves to the system's pinned nixpkgs.
