{pkgs, ...}: {
  # Kitty terminal emulator. Zsh and Starship live in their own modules.
  programs.kitty = {
    enable = true;
    enableGitIntegration = true;
    themeFile = "tokyo_night_storm";
    shellIntegration.enableZshIntegration = true;
    settings = {
      shell = "${pkgs.zsh}/bin/zsh";
    };
  };
}
