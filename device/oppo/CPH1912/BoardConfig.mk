# Board configuration for OPPO A5s (CPH1912).
# WIP: architecture/platform baseline only; not yet a complete build config.

TARGET_BOARD_PLATFORM := mt6765
TARGET_BOOTLOADER_BOARD_NAME := mt6765

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_VARIANT := cortex-a53

# The following must be verified from the exact stock recovery image and
# selected TWRP branch before being set:
# - TARGET_PREBUILT_KERNEL / TARGET_KERNEL_SOURCE
# - BOARD_KERNEL_IMAGE_NAME and boot image header version
# - BOARD_KERNEL_BASE, BOARD_KERNEL_PAGESIZE, offsets and cmdline
# - BOARD_FLASH_BLOCK_SIZE
# - BOARD_RECOVERYIMAGE_PARTITION_SIZE
# - BOARD_HAS_NO_REAL_SDCARD / storage layout
# - TW_THEME, screen dimensions and recovery UI settings
# - file-system and crypto flags
