{
  lib,
  pkgs,
  ...
}:
{
  # System-wide packages and the unfree package policy.
  environment.systemPackages = with pkgs; [
    #android session
    #adb
    #android-tools
    #samloader-rs

    home-manager
    libratbag
    nh
    opentabletdriver
    piper
  ];

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "steam"
    ];
}
