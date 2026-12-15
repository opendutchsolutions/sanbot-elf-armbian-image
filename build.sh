#!/bin/bash
# build.sh - build an Armbian image for the Sanbot Elf tablet.
#
#   ./build.sh [compile.sh options]          downloads the pinned sanbot-elf-bsp release
#   BSP_DEBS=/path/to/debs ./build.sh        uses local sanbot-elf-bsp packages instead
#
# Output in work/build/output/images. Needs Docker (Armbian builds inside a container).
#
# SPDX-License-Identifier: GPL-2.0
set -euo pipefail
ARMBIAN_REF=v26.11.0-trunk.159
BSP_VERSION=0.3.0
BSP_URL=https://github.com/opendutchsolutions/sanbot-elf-bsp/releases/download/v$BSP_VERSION
HERE=$(cd "$(dirname "$0")" && pwd)
B=$HERE/work/build

# Fetch into the folder rather than clone: CI restores its package cache into
# work/build/output before this runs.
if [ ! -f "$B/compile.sh" ]; then
  mkdir -p "$B"
  git -C "$B" init -q
  git -C "$B" fetch -q --depth 1 https://github.com/armbian/build.git "refs/tags/$ARMBIAN_REF"
  git -C "$B" checkout -q FETCH_HEAD
fi

rm -rf "$B/userpatches"
cp -a "$HERE/userpatches" "$B/userpatches"
mkdir -p "$B/userpatches/overlay"
if [ -n "${BSP_DEBS:-}" ]; then
  cp "$BSP_DEBS"/sanbot-elf-*.deb "$B/userpatches/overlay/"
else
  for p in sanbot-elf-bsp-dkms:all sanbot-elf-dtb:all sanbot-elf-usb-gadget:all \
           sanbot-elf-firmware:all sanbot-elf-camera:armhf; do
    f=${p%:*}_${BSP_VERSION}_${p#*:}.deb
    curl -fL -o "$B/userpatches/overlay/$f" "$BSP_URL/$f"
  done
fi

cd "$B"
./compile.sh build BOARD=sanbot-elf BRANCH=current RELEASE=trixie \
  BUILD_MINIMAL=no BUILD_DESKTOP=no KERNEL_CONFIGURE=no INSTALL_HEADERS=yes "$@"
