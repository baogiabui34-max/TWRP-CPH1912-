# Legacy device-tree settings recovered from October 2026 logs

Source: `Văn bản đã dán (1)(20261024-064631).txt`. The transcript contains grep output and selected excerpts from the old local tree at `/home/ao_ser/android/twrp/CPH1912_Device_Tree`; it does not preserve every source file in full.

## Product makefile facts

The grep output captured:
- `PRODUCT_DEVICE := CPH1912`
- `PRODUCT_NAME := omni_CPH1912`
- `PRODUCT_MODEL := CPH1912`
- Lunch target: `omni_CPH1912-eng`

The same directory also contained a separate `omni_CPH1909.mk` with CPH1909 product identifiers. Do not confuse that donor product with the CPH1912 target.

## BoardConfig settings visible in the saved grep output

The historical BoardConfig output included these exact lines:

```make
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
RECOVERY_SDCARD_ON_DATA := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_Y_OFFSET := 50
TW_H_OFFSET := -50
TWRP_INCLUDE_LOGCAT := true
```

The excerpt also showed `TARGET_OTA_ASSERT_DEVICE := CPH1912`, `BOARD_KERNEL_IMAGE_NAME := Image.gz-dtb`, and `TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image.gz-dtb`.

**Do not paste this block into the current tree without review.** These are historical settings from an older TWRP/Omni build context. The branch may use different variable names or behavior, and display offsets/input blacklists require live-device validation.

## Kernel provenance warning from the same transcript

The old tree's README explicitly stated that the bootstrap kernel came from a public CPH1909 Android 8.1 tree and must be replaced with a kernel extracted from the exact CPH1912 A.24 `boot.img` before release. The transcript also showed historical SHA256 checks for a local prebuilt and its backup, but the binary files themselves are not present in this GitHub repository. Hashes alone cannot establish the provenance or compatibility of a missing binary.

## mkbootimg tooling evidence

The transcript captured the Android source-tree mkbootimg help and paths:
- `system/core/mkbootimg/mkbootimg`
- `out/host/linux-x86/bin/mkbootimg`

The output confirms the old build environment had a host mkbootimg binary. It does not preserve enough of the command invocation to reproduce the exact image pack operation.

## Validation checklist before reuse

- Confirm selected TWRP branch and supported BoardConfig variables.
- Confirm kernel image format and header values against the target firmware.
- Confirm whether the current TWRP UI needs the old Y/H offsets.
- Confirm `hbtp_vm` is actually an unwanted input node on the device.
- Check SD-card-on-data behavior and storage layout.
- Re-test USB with default USB init excluded; verify ADB and MTP separately.
