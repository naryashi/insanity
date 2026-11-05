# insanity

A modular NixOS flake for a ThinkBook 14 G3 ACL, managed with Home Manager.

> This setup is personal. It fits this machine and my preferences.

## Hardware

| Component | Spec |
|-----------|------|
| Laptop | ThinkBook 14 G3 ACL |
| CPU | Ryzen 5 5600U |
| RAM | 16 GB DDR4-3200 |
| GPU | AMD Radeon Graphics (integrated) |

## Features

- NixOS unstable with flakes and Home Manager
- GNOME desktop with a small mutable dconf and GTK configuration
- Categorized CLI, desktop, language, and development packages
- Declarative VS Code template under `modules/dev`
- Hardened kernel and sysctl settings with a firewall configuration
- Podman/Docker container support and AppImage integration
- Helper scripts for rebuilding and Flatpak integration

## Structure

```
.
├── flake.nix                     # Flake entry point
├── flake.lock                    # Pinned dependencies
├── scripts/
│   ├── build.sh                  # Rebuild the system and update the flake
│   └── flatpak.sh                # Flatpak integration
└── hosts/
    └── kinni/
        ├── configuration.nix     # Host entry point
        ├── hardware/
        │   ├── default.nix       # Hardware module imports
        │   ├── boot.nix          # GRUB, kernel and boot options
        │   ├── generated.nix     # Generated hardware configuration
        │   ├── drivers.nix       # GPU, CPU, firmware and peripherals
        │   └── filesystems.nix   # Btrfs mount options
        ├── system/
        │   ├── default.nix       # Active system module imports
        │   ├── appimage.nix      # AppImage and nix-ld support
        │   ├── audio.nix         # PipeWire and JACK
        │   ├── containers.nix    # Podman, Docker and distrobox
        │   ├── desktop/
        │   │   ├── default.nix   # Desktop module imports
        │   │   └── gnome.nix     # GDM and GNOME
        │   ├── locale.nix        # Time zone, locale and keymap
        │   ├── networking.nix    # Hostname, NetworkManager and firewall
        │   ├── nix.nix           # Nix daemon, nh and flake variables
        │   ├── packages.nix      # System packages and unfree policy
        │   ├── power.nix         # Power management
        │   ├── programs.nix      # Desktop programs and services
        │   ├── security.nix      # Kernel and network hardening
        │   ├── state.nix         # Release state and disabled services
        │   ├── users.nix         # Primary user account
        │   └── optional/
        │       └── cybersec.nix  # Optional security tooling
        └── home/
            └── naryashi/
                ├── home.nix      # Home Manager entry point
                └── modules/
                    ├── desktop/
                    │   ├── default.nix  # Desktop imports
                    │   └── gnome.nix    # GNOME apps and settings
                    ├── dev/
                    │   ├── default.nix  # Development imports
                    │   ├── languages.nix # Language toolchains
                    │   ├── tools.nix     # Build, debug and Nix tools
                    │   └── vscode.nix    # VS Code extensions and settings
                    ├── packages/
                    │   ├── default.nix  # Package imports
                    │   ├── cli.nix      # CLI tools
                    │   └── desktop.nix  # Desktop applications
                    └── terminal/
                        ├── default.nix  # Terminal imports
                        ├── kitty.nix    # Kitty terminal
                        ├── starship.nix # Starship prompt
                        └── zsh.nix      # Zsh shell
```

## Usage

Rebuild the host:

```sh
./scripts/build.sh
```

Apply only the Home Manager configuration:

```sh
home-manager switch --flake .#naryashi@kinni
```

## Notes

This configuration is tailored to the ThinkBook above. Hardware, users, and
preferences will differ on other machines.
