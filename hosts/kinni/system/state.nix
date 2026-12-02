{ ... }: {
  # Release state and services that are intentionally disabled.
  system.stateVersion = "26.11";

  systemd.services.fwupd-refresh = {
    enable = false;
    wantedBy = [ ];
  };
}
