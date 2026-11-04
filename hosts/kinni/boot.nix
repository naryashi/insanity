{pkgs, ...}: {
  #kernel and boot

  boot.kernelPackages = pkgs.linuxPackages_latest;
  #boot.kernelPackages = pkgs.linuxPackages_xanmod_latest;
  # Bootloader.
  boot.loader.systemd-boot = {
    enable = false;
    /*
    editor = false;
    consoleMode = "keep";
    memtest86.enable = false;
    configurationLimit = 5;
    */
  };

  #grub
  boot.loader.grub = {
    enable = true;
    splashMode = "normal";
    device = "nodev";
    efiSupport = true;
    useOSProber = false;
  };

  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.kernelModules = [
  # USB
  "usb_storage" "uinput" "usbhid" "usbserial"
  # DVD
  #"udf" "iso9660"
  # GPU
  "amdgpu" 
  ];
  boot.kernelParams = [
    "amd_pstate=active"
  ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 60;
  };

  boot.blacklistedKernelModules = [
  # Obscure network protocols
  "ax25" "netrom" "rose"

  # Old or rare or insufficiently audited filesystems
  "adfs" "affs"
  "bfs" "befs"
  "cramfs"
  "efs" "erofs" "exofs"
  "freevxfs" "f2fs"
  "hfs" "hpfs"
  "jfs"
  "minix"
  "nilfs2"
  "omfs"
  "qnx4" "qnx6"
  "sysv"
  "ufs"
  ];
}
