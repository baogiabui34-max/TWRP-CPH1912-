# OPPO A5s CPH1912 device tree (WIP)

This is an initial scaffold, **not a build-ready or flashable device tree**.

## Confirmed baseline
- SoC/platform family: MediaTek MT6765 / `oppo6765_18511`
- Product target: OPPO A5s CPH1912
- Stock recovery: Android 8.1.0 / SDK 27
- Stock kernel baseline: 4.9.77+

## Required before a real build
1. Pin the TWRP source branch and match its product inheritance conventions.
2. Verify architecture and CPU settings against the target kernel/toolchain.
3. Extract the exact partition map and create a complete recovery fstab.
4. Verify boot image header, page size, base, offsets, cmdline and DTB placement.
5. Set recovery image size and any MTK-specific image packaging requirements.
6. Build, inspect and test boot/ADB/display/touch/USB/storage.

Never flash this scaffold. Keep the stock recovery and full firmware backed up.
