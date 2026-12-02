{ pkgs, ... }: {
  # GNOME applications and shell extensions, grouped by category.
  home.packages = with pkgs; [
    # GNOME apps
    baobab
    dconf-editor
    gnome-calculator
    gnome-disk-utility
    gnome-tweaks
    nautilus
    ptyxis

    # GNOME Shell extensions
    gnomeExtensions.blur-my-shell
    gnomeExtensions.just-perfection
    gnomeExtensions.vitals
  ];

  # Mutable GNOME settings. dconf values can still be changed at runtime and

  # are only re-applied on the next Home Manager activation.
  /*
    dconf.settings = {
      "org/gnome/desktop/interface" = {
        clock-show-weekday = false;
      };
      "org/gnome/desktop/calendar" = {
        show-weekdate = false;
      };
    };
  */
  # Small GTK config.
  # Fixed: the old `gtk.gtk3.extraConfig.Settings` nesting did not exist;
  # `extraConfig` takes flat key/value pairs.
  gtk = {
    enable = true;
    colorScheme = "dark";
  };
}
