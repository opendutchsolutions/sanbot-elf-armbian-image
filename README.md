# sanbot-elf-armbian-image

Scripts to build an Armbian image for the Sanbot Elf tablet (Allwinner A83T).
Unofficial, not affiliated with Qihan.

The image runs Armbian's stock `current` kernel (6.18). Nothing in the kernel is
patched: the board-specific parts come from the
[sanbot-elf-bsp](https://github.com/opendutchsolutions/sanbot-elf-bsp) packages,
installed into the image:

- `sanbot-elf-bsp-dkms`: display and panel drivers, built by DKMS
- `sanbot-elf-dtb`: the board device tree

## Building

Needs Docker; Armbian builds inside a container.

```sh
./build.sh                              # with the pinned sanbot-elf-bsp release
BSP_DEBS=/path/to/debs ./build.sh       # with locally built sanbot-elf-bsp packages
./build.sh BUILD_MINIMAL=yes            # extra options go to Armbian's compile.sh
```

The image ends up in `work/build/output/images/`.

CI builds the image for every pull request. Runs on `main` (after a merge) keep it as
the `image` artifact. Tags `vX.Y.Z` attach the xz-compressed image to a GitHub release.

| Pinned | Where |
|---|---|
| Armbian build framework | `ARMBIAN_REF` in `build.sh` |
| sanbot-elf-bsp release | `BSP_VERSION` in `build.sh` |

## Layout

| Path | What |
|---|---|
| `build.sh` | Clones Armbian, adds `userpatches/` and the BSP packages, runs `compile.sh` |
| `userpatches/config/boards/sanbot-elf.csc` | Board definition (sun8i family, `sanbot_elf_defconfig`) |
| `userpatches/u-boot/v2026.07-sunxi/board_sanbot-elf/` | U-Boot patches: eMMC calibration, device tree, defconfig |
| `userpatches/customize-image.sh` | Installs the BSP packages in the image |

U-Boot is the one part still carried as patches: it isn't a kernel module, so it
can't come from a package.
