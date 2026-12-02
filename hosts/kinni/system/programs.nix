{ ... }: {
  # Desktop-facing programs and services that are not audio or network related.
  programs = {
    firefox.enable = true;
    dconf.enable = true;
    gamemode.enable = true;
    steam.enable = true;
    direnv.enable = true;

  };

  services = {
    xserver.enable = false;
    flatpak.enable = true;
    ratbagd.enable = true;
    upower.enable = true;
  };
}
