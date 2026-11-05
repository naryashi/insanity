{...}: {
  # User packages, split into CLI tools and desktop applications.
  imports = [
    ./cli.nix # CLI tools grouped by category
    ./desktop.nix # Desktop, font and gaming packages
  ];
}
