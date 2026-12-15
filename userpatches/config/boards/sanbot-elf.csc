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

# Armbian builds "current" from the head of linux-6.18.y, so every stable
# release changes the kernel's hash and the image no longer gets Armbian's
# prebuilt kernel: CI then compiles the whole kernel. Lock it to the
# release the image was tested on; bump it together with ARMBIAN_REF.
function mainline_kernel_decide_version__600_sanbot_lock_6_18() {
	[[ "${KERNEL_MAJOR_MINOR}" != "6.18" ]] && return 0
	declare -g KERNELBRANCH="tag:v6.18.67"
	display_alert "sanbot-elf: locked kernel" "KERNELBRANCH='${KERNELBRANCH}'" "info"
}
