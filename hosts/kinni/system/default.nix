{...}: {
  # Active system modules. Optional modules are listed but disabled.
  imports = [
    ./appimage.nix # AppImage and nix-ld support
    ./audio.nix # PipeWire and JACK
    ./containers.nix # Podman, Docker and distrobox
    ./desktop # GNOME desktop
    ./locale.nix # Time zone, locale and keymap
    ./networking.nix # Hostname, NetworkManager and firewall
    ./nix.nix # Nix daemon, nh and flake variables
    ./packages.nix # System packages and unfree policy
    ./power.nix # Power management
    ./programs.nix # Desktop programs and services
    ./security.nix # Kernel and network hardening
    ./state.nix # Release state and disabled services
    ./users.nix # Primary user account

    # Optional: extra security and network tooling.
    # ./optional/cybersec.nix
  ];
}
