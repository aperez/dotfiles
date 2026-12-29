host := `hostname`

default:
    @just --list

# Build and switch to this machine's config
rebuild *args:
    sudo nixos-rebuild switch --file . --attr {{host}} {{args}}

# Bump pins, then commit npins/sources.json
update:
    npins update

[private]
live-iso:
    #!/usr/bin/env bash
    if [[ $(findmnt -no FSTYPE /) != tmpfs || ! -d /iso ]]; then
        echo "refusing: only runs from the NixOS installer ISO" >&2
        exit 1
    fi

# Write hosts/<target>/hardware.nix for this machine
hardware target:
    sudo nixos-generate-config --no-filesystems --show-hardware-config > hosts/{{target}}/hardware.nix

# WIPE the disk and partition it for <target>
partition target: live-iso
    sudo $(nix-build --no-out-link -A {{target}}.config.system.build.diskoScript)

# Install <target> onto /mnt
install target: live-iso
    sudo nixos-install --no-root-passwd --no-channel-copy --file . --attr {{target}}
    sudo nixos-enter --root /mnt -c 'passwd aperez'
