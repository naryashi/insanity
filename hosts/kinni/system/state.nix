{...}: {
  # Release state and services that are intentionally disabled.
  system.stateVersion = "26.05";

  systemd.services.fwupd-refresh = {
    enable = false;
    wantedBy = [];
  };
}
