{...}: {
  # Power management: performance governor and power-profiles-daemon.
  services.power-profiles-daemon.enable = true;

  powerManagement = {
    enable = true;
    cpuFreqGovernor = "performance";
    cpufreq.max = null;
    cpufreq.min = null;
  };
}
