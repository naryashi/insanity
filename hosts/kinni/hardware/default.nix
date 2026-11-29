{...}: {
  # Host hardware: boot, filesystems, drivers and the generated configuration.
  imports = [
    ./boot.nix # GRUB, kernel and boot parameters
    ./generated.nix # Generated disk and hardware configuration
    ./drivers.nix # GPU, CPU microcode, firmware and peripherals
    #./filesystems.nix # Btrfs mount options
  ];
}
