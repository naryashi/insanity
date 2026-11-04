{
  modulesPath,  
  pkgs,
  lib,
  ...
}:
{
  imports = [
    "${modulesPath}/profiles/hardened.nix"
  ];

  /*
  security.apparmor = lib.mkDefault {
    enable = true;
  };

  #pkgs
  environment.systemPackages = with pkgs; [
    apparmor-parser
    apparmor-profiles
    apparmor-pam
    apparmor-utils
    apparmor-bin-utils
  ];
  */
  #kernel security
  security.protectKernelImage = true;
  security.lockKernelModules = true;

  # Ignore outgoing ICMP redirects (this is ipv4 only)
  boot.kernel.sysctl."net.ipv4.conf.all.send_redirects" = mkDefault false;
  boot.kernel.sysctl."net.ipv4.conf.default.send_redirects" = mkDefault false;

  # Disable bpf() JIT (to eliminate spray attacks)
  boot.kernel.sysctl."net.core.bpf_jit_enable" = mkDefault false;

  # Disable ftrace debugging
  boot.kernel.sysctl."kernel.ftrace_enabled" = mkDefault false;
  #NETWORK
  networking.hostName = "kinni"; # Define hostname.

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  networking.networkmanager.wifi.powersave = false;
  networking.networkmanager.enable = true;

  #firewall
  networking.firewall.enable = true;
  services.networkd-dispatcher = {
    enable = false;
  };

  systemd.services.security = {
    description = "the default and most important things for security in NixOS";
    after = ["network.target"];
    #systemd hardening process
    # This is where the real unit options are set
    serviceConfig = {
      # Mount the entire fs as read-only.
      #ProtectSystem = "strict";

      # Should almost always be used.
      # Only use a different value if running a binary for a different CPU
      # architecture, for example x86 on x64
      #
      # Can almost always be set.
      SystemCallArchitectures = "native";

      # Make /proc unreadable by the service
      #
      # Can almost always be set.
      #ProtectProc = "invisible";

      # Run within a fs namespace.
      # Implied by other options, but good to make explicit.
      #
      # Should almost always be true.
      #PrivateMounts = true;

      # Makes /dev mostly empty except for /dev/null and other pseudo devices.
      # Makes /dev read-only. Note that is disables all /dev access, so
      # for services that need devices, see the below attribute.
      #
      # Should usually be enabled, unless the service need hardware acceleration
      #PrivateDevices = true;

      # Specific devices to allow under /dev
      # Note that if set, `PrivateDevices` must be false.
      # Usually needed for services that use GPU, hwaccel, or the system clocks
      #

      # Creates a private /tmp for the service
      # Should almost always be enabled
      PrivateTmp = true;

      # Creates a user/group namespace
      # Maps the root user and the service user into the namespace
      # If more are needed, see systemd.exec(5)
      #
      # Should almost always be enabled.
      PrivateUsers = true;

      # Make /home empty and inaccessible
      # Redundant with the RootDirectory, but good to make explicit
      #
      # Should almost always be enabled. Bind mount directories if required.
      #ProtectHome = true; this is very interessant

      # Create hostname namespace to protect the system hostname from being modified
      # Can be set to true, or a hostname can be specified with "yes:example.com"
      #
      # Should almost always be enabled
      #ProtectHostname = true;

      # Disables requests for realtime scheduling
      # Protects against potential DOS attacks
      #
      # Should almost always be enabled.
      RestrictRealtime = true;

      # Disables the ability to create namespaces
      #
      # Should almost always be enabled
      RestrictNamespaces = true;

      # Disables memory being able to be writable and executable.
      # The only time this should be disabled is with a JIT runtime like
      # .NET, the JVM, and others.
      # There are also some C programs that use trampolines that require this
      # disabled as well.
      #
      # Should usually be enabled.
      MemoryDenyWriteExecute = false;
    };
  };
}
