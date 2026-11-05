{pkgs, ...}: {
  # CLI tools, grouped by category.
  home.packages = with pkgs; [
    # shell and prompt
    fish
    starship

    # files and search
    bat
    eza
    fd
    ripgrep
    tree

    # navigation
    fzf
    zoxide

    # git and GitHub
    delta
    gh
    git
    git-lfs
    lazygit

    # Kubernetes
    helmfile
    k9s
    kubectl

    # network
    curl
    wget

    # data and text
    jq
    tldr
    yq-go

    # system and monitoring
    btop
    ncdu
    nix-output-monitor
    onefetch

    # terminal multiplexer
    zellij

    # archives
    unzip

    # miscellaneous
    fastfetch
    grc
    just
  ];
}
