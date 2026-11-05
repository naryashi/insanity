{pkgs, ...}: {
  # Language toolchains, grouped by language.
  home.packages = with pkgs; [
    # C / C++
    #clang
    #clang-tools
    #gcc

    # Python
    pyright
    python3
    python3Packages.pip
    python3Packages.virtualenv
    ruff

    # Rust
    cargo-audit
    cargo-deny
    cargo-expand
    cargo-flamegraph
    cargo-watch
    rustc
    rustup

    # .NET
    dotnet-sdk
    mono

    # Java
    nixpkgs-openjdk-updater
    openjdk
    openjdk21
  ];
}
