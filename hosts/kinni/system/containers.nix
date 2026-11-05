{pkgs, ...}: {
  # Container runtimes and desktop tools (Podman, Docker and distrobox).
  environment.systemPackages = with pkgs; [
    buildah
    catatonit
    conmon
    devpod
    docker
    docker-compose
    distrobox
    fuse-overlayfs
    lazydocker
    podman
    podman-compose
    podman-desktop
    runc
    skopeo
    slirp4netns
    toolbox

    # distrobox wrapper pointing to the system profile
    (distrobox.overrideAttrs (oldAttrs: {
      postInstall =
        (oldAttrs.postInstall or "")
        + ''
          for file in $out/bin/*; do
            sed -i 's|distrobox_path="$(dirname "$(realpath "$0")")"|distrobox_path="/run/current-system/sw/bin"|g' "$file"
            sed -i 's|distrobox_path="$(dirname "$(readlink -f "$0")")"|distrobox_path="/run/current-system/sw/bin"|g' "$file"
          done
        '';
    }))
  ];

  virtualisation = {
    oci-containers.backend = "podman";
    containers = {
      # updated: `registries.search` is deprecated in the current nixpkgs.
      registries.settings.registry = [
        {location = "docker.io";}
        {location = "ghcr.io";}
      ];
      enable = true;
    };

    docker = {
      enable = true;
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };

    podman = {
      enable = true;
      defaultNetwork.settings.dns_enabled = true;
      autoPrune.enable = true;
      autoPrune.flags = [
        "--all"
      ];
    };
  };
  # removed: commented-out `boot.binfmt.emulatedSystems` block. It was
  # never active and is not needed for the current container setup.
}
