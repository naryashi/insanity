{pkgs, ...}: {
  # Optional security and network tooling.
  # Enable it by uncommenting ./optional/cybersec.nix in system/default.nix.
  environment.systemPackages = with pkgs; [
    aircrack-ng
    binwalk
    burpsuite
    ffuf
    gdb
    ghidra
    gobuster
    hashcat
    john
    masscan
    metasploit
    netcat-openbsd
    nikto
    nmap
    radare2
    socat
    sqlmap
    tshark
    volatility3
    wireshark
    zap
  ];

  programs.wireshark.enable = true;
}
