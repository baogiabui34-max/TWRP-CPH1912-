# Build and ramdisk comparison findings — 2026-11-29 / 2026-11-30

Sources reviewed:
- `Văn bản đã dán (1)(20261129-141059).txt` (659 lines)
- `Văn bản đã dán (1)(20261130-112822).txt` (226 lines)

These are historical build outputs and diffs, not proof that the current scaffold builds or that every listed property came from a final flashable image.

## 1. TWRP ramdisk versus CPH1912 stock recovery

The November 29 diff records these CPH1912 MT6765 recovery behaviors:

- UDC controller name: `musb-hdrc`.
- On `ro.debuggable=0`, stock init writes `2` to `/sys/class/udc/musb-hdrc/device/cmode` and starts `adbd`.
- When `sys.usb.ffs.ready=1`, stock init configures the ConfigFS gadget and binds it to `musb-hdrc`.
- The MTK eMMC boot-region aliases are conditionally created from `/dev/block/mmcblk0boot0` and `/dev/block/mmcblk0boot1` when `ro.mtk_emmc_support=1`.
- The stock/TWRP `ueventd.rc` diff adds `/dev/v4l-touch*` with mode `0660`, owner `root`, group `input` in the TWRP ramdisk.

The diff is useful evidence for USB bring-up and touch-node permissions. It does not establish that the v4l touch node is the only input path or that this exact rule is required on every firmware build.

## 2. Historical generated build properties

The November 29 build output showed:

| Property | Captured value |
|---|---|
| Product model | OPPO A5s |
| Product brand | oppo |
| Product name | omni_CPH1912 |
| Product device | CPH1912 |
| Product hardware | 18511 |
| LCD density | 480 |
| Build flavor | omni_CPH1912-eng |
| Build SDK | 28 |
| VNDK version | 28 |
| VNDK lite | true |
| Zygote | zygote64_32 |
| Treble enabled | false |
| Kernel ID property | 4.9.77 in the stock-property diff |

The generated properties also contained an Omni version string `16.1.0`. Do not interpret that string as Android API level 16: the same output explicitly reports SDK 28, which corresponds to Android 9-era platform APIs. It is a ROM/version label in this build context.

The historical build used `omni_CPH1912-eng`, and its generated fingerprint included `oppo/omni_CPH1912/CPH1912`. This is evidence of a prior build configuration, not a recommended fingerprint for release.

## 3. Product identity discrepancy in stock properties

The stock property diff includes several inherited values identifying the firmware as CPH1909, while other OPPO project properties identify hardware `18511` and market name A5s. Examples in the captured diff include:
- `ro.product.model=CPH1909`
- `ro.product.device=CPH1909`
- `ro.product.name=CPH1909`
- `ro.product.hw=18511`
- `ro.build.version.ota=CPH1909EX_11.A.24_0240_201906291420`

This supports the earlier warning that the stock recovery/property set contains CPH1909 identifiers despite the CPH1912 target mapping. Do not use a single model property as the sole device identity check. Verify the exact physical device, project mapping and firmware package together.

## 4. USB init interpretation

The stock ramdisk diff shows a deliberately minimal ADB path bound to `musb-hdrc`. The separate earlier October 23 transcript contains a more extensive ConfigFS setup with ADB, MTP and mass-storage functions. Those are not necessarily the same active configuration or same recovery image revision.

For the TWRP tree:
- Existing historical BoardConfig output included `TW_EXCLUDE_DEFAULT_USB_INIT := true`.
- This means the custom USB init script was intended to replace TWRP's default USB init in that historical setup.
- Do not enable both custom and default gadget initialization without checking the selected TWRP branch's init imports and testing enumeration.
- ADB and MTP should be tested separately; a successful ADB connection does not prove MTP works.

## 5. November 30 build output inventory

The November 30 transcript lists a populated recovery root with `adbd`, `hwservicemanager`, `keystore`, `keystore_auth`, `libtwrpmtp-ffs.so`, filesystem utilities and multiple HAL libraries.

This confirms that a build output directory existed and that these files were staged in its recovery root. It does **not** prove the final recovery image was packed successfully, booted, or that the HAL libraries were compatible with the target vendor image. Treat the inventory as a build-stage snapshot only.

## 6. Follow-up checks

- Recover the exact historical `BoardConfig.mk` and product makefile contents before modifying the current scaffold.
- Compare current `init.recovery.mt6765.rc` and `init.recovery.usb.rc` with the stock diff and the selected TWRP branch.
- Verify touch input nodes from a live recovery log before retaining the `/dev/v4l-touch*` ueventd rule.
- Check whether the current target firmware actually exposes eMMC boot-region aliases and whether TWRP needs them.
- Confirm final image packing, boot, ADB, MTP, display, touch and storage on hardware before calling the tree usable.
