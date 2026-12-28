#!/bin/sh
# Builds RNDS-Stream-aarch64.flatpak. Run on an arm64 Linux PC
# (on x86_64 it also works with qemu-user-static installed, but slowly).
# Needs: flatpak, flatpak-builder, and internet access.
set -eu
cd "$(dirname "$0")"
ID=io.github.gavff64.RNDSStream
FLATHUB=https://dl.flathub.org/repo/flathub.flatpakrepo

flatpak remote-add --user --if-not-exists flathub "$FLATHUB"
flatpak-builder --user --arch=aarch64 --install-deps-from=flathub \
  --force-clean --repo=repo-arm64 build-arm64 "flatpak/$ID.yml"
flatpak build-bundle --arch=aarch64 --runtime-repo="$FLATHUB" \
  repo-arm64 RNDS-Stream-aarch64.flatpak "$ID"

echo "Built $PWD/RNDS-Stream-aarch64.flatpak"
