{...}: {
  # Hostname, NetworkManager and firewall.
  networking.hostName = "kinni";
  networking.networkmanager.enable = true;
  networking.networkmanager.wifi.powersave = false;

  networking.firewall.enable = true;
  services.networkd-dispatcher.enable = false;
}
