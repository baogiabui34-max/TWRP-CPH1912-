# TWRP for OPPO A5s (CPH1912)

> **Status: WIP — bring-up notes only. Not a flashable recovery build.**

Unofficial device-tree work for the OPPO A5s CPH1912 (MediaTek MT6765, platform identifier `oppo6765_18511`).

## Target baseline

- Device: OPPO A5s
- Model: CPH1912
- SoC: MediaTek MT6765
- Platform: `oppo6765_18511`
- Stock recovery baseline observed: Android 8.1 / SDK 27
- Stock kernel baseline observed: 4.9.77+

## Planned device-tree layout

```
device/oppo/CPH1912/
├── AndroidProducts.mk
├── BoardConfig.mk
├── device.mk
├── recovery.fstab
├── twrp_CPH1912.mk
└── recovery/
```

Build configuration files are intentionally pending until partition data, boot-image format, kernel/DTB handling, and the selected TWRP branch are verified.

## Bring-up checklist

- [ ] Confirm partition names, sizes, offsets and filesystem types from the exact stock scatter.
- [ ] Confirm boot-image header and kernel/DTB arrangement.
- [ ] Select and pin the TWRP branch and Android base.
- [ ] Add device configuration and recovery fstab.
- [ ] Build and inspect the image.
- [ ] Validate boot, ADB, display, touch, USB and storage.
- [ ] Validate encryption/decryption separately; do not assume it works.

## Safety

Do not flash an image from this repository until it is built for the exact device variant and verified. Keep an untouched copy of the stock firmware and recovery image.

No license has been selected yet.
