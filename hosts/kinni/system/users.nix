{
  pkgs,
  lib,
  ...
}: {
  # Primary user account, groups and sub-UID/GID ranges.
  users.users.naryashi = {
    isNormalUser = true;
    description = "naryashi";
    # sorted alphabetically
    extraGroups = [
      "audio"
      "disk"
      "docker"
      "flatpak"
      "gamemode"
      "kvm"
      "networkmanager"
      "pipewire"
      "podman"
      "users"
      "video"
      "virtualisation"
      "wheel"
      "wireshark"
    ];
    subGidRanges = [
      {
        count = 65536;
        startGid = 100000;
      }
    ];
    subUidRanges = [
      {
        count = 65536;
        startUid = 100000;
      }
    ];
    ignoreShellProgramCheck = true;
    shell = pkgs.zsh;
  };
}
