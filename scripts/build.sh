#!/usr/bin/env bash
set -euo pipefail

# Rebuild the NixOS host from this flake.
# removed: the old destructive `rm -rf`, bare `mv`, `chown` and `chmod`
# lines. They were unsafe/no-ops and assumed a fixed checkout location.

HOST="kinni"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
HW_CONFIG="/etc/nixos/hardware-configuration.nix"
TARGET_HW="${REPO_DIR}/hosts/${HOST}/hardware/generated.nix"

if [[ -f "${HW_CONFIG}" ]]; then
  sudo install -o "$(id -u)" -g "$(id -g)" -m 0644 "${HW_CONFIG}" "${TARGET_HW}"
fi

clear
sudo nixos-rebuild switch --flake "path:${REPO_DIR}#${HOST}"

if command -v nh >/dev/null 2>&1; then
  NH_OS_FLAKE="${REPO_DIR}" nh os switch -u
else
  echo "nh not found, skipping the update step" >&2
fi

"${REPO_DIR}/scripts/flatpak.sh"

echo "End :3"
