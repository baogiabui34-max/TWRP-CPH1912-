# Verified device notes

Re-check every value against the exact CPH1912 firmware before using it in build configuration.

- Target: OPPO A5s CPH1912
- SoC/platform: MediaTek MT6765 / `oppo6765_18511`
- Stock recovery baseline: Android 8.1.0, SDK 27.
- Stock recovery properties were observed to contain CPH1909 labels even though project information maps platform 18511 to CPH1912. Do not identify the target from the model string alone.
- Stock kernel baseline: 4.9.77+.
- CPH1909 and CPH1912 DTB/DTS hashes were previously observed to match in the firmware comparison; verify again before relying on that result.

## Still required

- Exact partition map and fstab entries
- Boot image header / offsets for the selected image format
- TWRP branch and Android base selection
- Kernel source or confirmed prebuilt kernel/DTB arrangement
- Display, touch, USB, storage and decryption validation
