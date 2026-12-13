# Legacy CPH1912 device-tree findings

Recovered from an earlier working directory:
`~/android/twrp/CPH1912_Device_Tree/`

## Previously recorded files
- `AndroidProducts.mk`
- `BoardConfig.mk`
- `omni_CPH1912.mk`
- `omni_CPH1909.mk`
- `vendorsetup.sh`
- `Android.mk`
- `recovery.fstab`
- `recovery/root/etc/twrp.fstab`
- `recovery/root/init.recovery.mt6765.rc`
- `recovery/root/init.recovery.usb.rc`
- `FIRMWARE_A24_NOTES.md`
- `A24_DEVICE_VALIDATION.md`
- `scripts/validate-config.sh`
- `.github/workflows/build-twrp.yml`
- `prebuilt/README.md`

The saved transcript identifies a prior GitHub remote named `baogiabui34-max/CPH1912_Device_Tree`, but a repository lookup during this recovery attempt returned 404. The source contents are therefore not currently verified as retrievable from GitHub.

## Build approach recorded at the time
- Product target: `omni_CPH1912`
- Lunch target: `omni_CPH1912-eng`
- Android 8.1 / TWRP 8.1-era build conventions.
- A workflow attempted a shallow checkout of the public CPH1909 Android 8.1 tree and overlaid CPH1912 draft files.

## Critical donor-kernel warning
The old workflow used a bootstrap `Image.gz-dtb` from the public CPH1909 tree:
`https://github.com/HemanthJabalpuri/twrp_OPPO_CPH1909/tree/android-8.1`

The old notes explicitly required replacing that donor kernel with a kernel extracted from the exact CPH1912 A.24 `boot.img` before any release. Do not assume CPH1909 and CPH1912 kernels or boot images are interchangeable.

A prior transcript recorded:
- CPH1912 `prebuilt/Image.gz-dtb` SHA-256: `1d6576fd21e634268f89c560a6f82520343fd8cc838752e1c9cbef81bd57f218`
- Backup named `Image.gz-dtb.cph1909.bak` SHA-256: `5b6c851fd695128fbbf3a4a0570b26200a6b409f7c35710b51826c866d4f2122`

These hashes identify files in the old environment only; the binaries themselves were not recovered here, so the hashes cannot establish their provenance or boot compatibility.

## Old validation checklist items
- Verify boot image header fields from the exact CPH1912 A.24 `boot.img`.
- Verify recovery partition size from the matching scatter.
- Replace the CPH1909 bootstrap kernel with the CPH1912 A.24 kernel.
- Validate recovery fstab and test boot, display, touch, ADB, USB and storage on hardware.

## Status
Historical notes only. The current repo's device tree remains a separate scaffold and must be reconciled with the selected TWRP branch before use.
