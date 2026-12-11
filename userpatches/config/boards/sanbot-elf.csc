# Allwinner A83T octa core, head tablet of the Sanbot Elf robot
BOARD_NAME="Sanbot Elf"
BOARD_VENDOR="sanbot"
BOARDFAMILY="sun8i"
BOARD_MAINTAINER=""
BOOTCONFIG="sanbot_elf_defconfig"
OVERLAY_PREFIX="sun8i-a83t"
KERNEL_TARGET="current"
# The display, panel and DTB come from the sanbot-elf-bsp packages that
# customize-image.sh installs; U-Boot from board_sanbot-elf in
# userpatches/u-boot.
