{...}: {
  # Terminal emulator, shell and prompt.
  imports = [
    ./kitty.nix # Kitty terminal emulator
    ./starship.nix # Starship prompt
    ./zsh.nix # Zsh shell
  ];
}
