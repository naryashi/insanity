{...}: {
  imports = [
    # Desktop applications and GNOME settings.
    ./modules/desktop

    # Development languages, tools and VS Code.
    ./modules/dev

    # CLI and desktop packages.
    ./modules/packages

    # Terminal emulator, shell and prompt.
    ./modules/terminal
  ];

  # Home Manager identity and release state.
  home.username = "naryashi";
  home.homeDirectory = "/home/naryashi";

  nixpkgs.config.allowUnfree = true;

  home.stateVersion = "26.11";
}
