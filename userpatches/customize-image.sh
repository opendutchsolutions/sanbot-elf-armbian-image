#!/bin/bash
# Runs in the image chroot. Arguments: $RELEASE $LINUXFAMILY $BOARD $BUILD_DESKTOP
set -euo pipefail

# The sanbot-elf-bsp packages build.sh put in userpatches/overlay. DKMS
# builds the drivers here against the image's kernel headers.
apt-get update
apt-get install -y /tmp/overlay/*.deb
apt-get clean
