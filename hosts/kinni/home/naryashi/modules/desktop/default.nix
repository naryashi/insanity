{...}: {
  # Desktop applications and user-level GNOME settings.
  imports = [
    ./gnome.nix # GNOME apps, extensions and dconf/GTK settings
  ];
}
