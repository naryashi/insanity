{ pkgs, ... }: {
  # Boot loader, kernel, initrd modules and boot-time hardening.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.loader.grub = {
    enable = true;
    splashMode = "normal";
    device = "nodev";
    efiSupport = true;
    useOSProber = false;
    theme = null;
  };

  boot.loader.efi.canTouchEfiVariables = true;

  boot.initrd.kernelModules = [
    # USB
    "usb_storage"
    "uinput"
    "usbhid"
    "usbserial"
    # GPU
    "amdgpu"
  ];

  boot.kernelParams = [
    "amd_pstate=active"
    # safe memory-hardening options
    "slab_nomerge"
    "page_alloc.shuffle=1"
  ];

  boot.kernel.sysctl = {
    "vm.swappiness" = 60;
  };

  # removed: commented-out "udf"/"iso9660" entries and the commented
  # xanmod kernel line; neither was active.
  boot.blacklistedKernelModules = [
    # obscure network protocols
    "ax25"
    "netrom"
    "rose"

    # old, rare or insufficiently audited filesystems
    "adfs"
    "affs"
    "bfs"
    "befs"
    "cramfs"
    "efs"
    "erofs"
    "exofs"
    "freevxfs"
    "f2fs"
    "hfs"
    "hpfs"
    "jfs"
    "minix"
    "nilfs2"
    "omfs"
    "qnx4"
    "qnx6"
    "sysv"
    "ufs"
  ];
}
