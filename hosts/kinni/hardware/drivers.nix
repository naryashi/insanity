{...}: {
  # Graphics, CPU microcode, firmware, Bluetooth and tablet support.
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.cpu.amd.updateMicrocode = true;
  hardware.enableRedistributableFirmware = true;

  # OpenTabletDriver and the uinput device it requires.
  hardware.opentabletdriver.enable = true;
  hardware.uinput.enable = true;

  hardware.bluetooth.enable = true;
}
