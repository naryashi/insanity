{ ... }: {
  # Zsh shell with completion, autosuggestions and syntax highlighting.
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "copypath"
        "git"
        "sudo"
      ];
    };
    shellAliases = {
      # system
      off = "shutdown now";
      upd-all = "nh os switch -u && nh home switch -u";
      nx = "sudo nixos-rebuild switch --flake path:/insanity#kinni";
      nx-test = "sudo nixos-rebuild dry-run --flake path:/insanity#kinni";
      # development
      nix-fmt = "alejandra .";
      nix-check = "nix flake check";

      # utils
      ls = "eza --icons";
      ll = "eza -l --icons --git";
      tree = "eza --tree --icons";
      cat = "bat";
      grep = "rg";
      find = "fd";
    };
  };
  # removed: redundant `oh-my-zsh` package; the oh-my-zsh module installs it.
  # removed: unused `os` and `fmt-test` aliases.
}
