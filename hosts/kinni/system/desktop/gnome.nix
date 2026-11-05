{
  pkgs,
  lib,
  ...
}: {
  # GNOME desktop, GDM and the trimmed system package set.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = lib.mkDefault true;

  # GNOME services, programs and packages
  services.gvfs.enable = true;
  services.gnome.gnome-online-accounts.enable = true;
  services.gnome.core-shell.enable = true;
  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;
  services.gnome.games.enable = false;
  services.gnome.localsearch.enable = false;
  services.gnome.sushi.enable = false;
  services.gnome.gnome-software.enable = false;
  services.gnome.gnome-initial-setup.enable = false;
  services.gnome.gnome-browser-connector.enable = false;
  services.gnome.gnome-remote-desktop.enable = false;
  programs.seahorse.enable = false;

  # sorted alphabetically
  environment.gnome.excludePackages = with pkgs; [
    aisleriot
    atomix
    decibels
    epiphany
    five-or-more
    four-in-a-row
    gnome-2048
    gnome-calculator
    gnome-calendar
    gnome-characters
    gnome-chess
    gnome-clocks
    gnome-connections
    gnome-console
    gnome-contacts
    gnome-font-viewer
    gnome-klotski
    gnome-logs
    gnome-mahjongg
    gnome-maps
    gnome-mines
    gnome-music
    gnome-nibbles
    gnome-robots
    gnome-sudoku
    gnome-system-monitor
    gnome-taquin
    gnome-tecla
    gnome-tetravex
    gnome-text-editor
    gnome-weather
    hitori
    iagno
    lightsoff
    loupe
    nautilus
    papers
    quadrapassel
    showtime
    simple-scan
    swell-foop
    tali
    yelp
  ];
}
