{pkgs, ...}: {
  # General packages, grouped by category.
  home.packages = with pkgs; [
    # system tools
    btrfs-progs
    cpu-x
    gparted
    mission-center

    # audio
    alsa-utils

    # terminal
    kitty

    # fonts
    fira-code
    fira-code-symbols
    nerd-fonts.adwaita-mono
    nerd-fonts.symbols-only
    nerd-fonts.victor-mono

    # gaming
    gamemode
    gpu-screen-recorder-gtk
    heroic
    steam
    steam-run
  ];
}
