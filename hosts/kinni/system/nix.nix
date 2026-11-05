{lib, ...}: {
  # Nix daemon settings, automatic cleanup and flake environment variables.
  nix.settings = lib.mkDefault {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    auto-optimise-store = true;
    cores = 0;
    max-jobs = "auto";
    sandbox = true;
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
    flake = "/insanity";
  };

  environment.variables = {
    NH_FLAKE = "/insanity";
    NH_OS_FLAKE = "/insanity";
    NH_HOME_FLAKE = "/insanity";
  };
}
