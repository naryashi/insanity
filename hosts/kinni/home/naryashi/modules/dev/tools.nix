{pkgs, ...}: {
  # Development tools, grouped by purpose.
  home.packages = with pkgs; [
    # build systems
    autoconf
    automake
    cmake
    gnumake
    libtool
    meson
    ninja
    pkg-config

    # debuggers and analysis
    gdb
    strace
    valgrind

    # Nix tooling
    alejandra
    deadnix
    nil
    nix
    nix-eval-jobs
    nix-tree
    nix-update
    nixd
    statix

    # helpers
    hyperfine
    shellcheck
    shfmt
    tokei

    # editors and agents
    helix
    opencode
    opencode-desktop
  ];
}
