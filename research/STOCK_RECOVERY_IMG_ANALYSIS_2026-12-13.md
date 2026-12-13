# Stock Recovery Image Analysis — 2026-12-13

## Source and handling

- User-provided source: `recovery.img`
- Analysis performed on the uploaded image; the proprietary image and extracted binaries are not included in this repository.
- File size: 32,286,320 bytes.
- SHA-256: `a01a4e0067ce3988d53abc5ee222ff894ca42c8e3ceb9b1522e9cac0ac1ca2c1`.
- The ramdisk was gzip-decompressed and its CPIO archive enumerated (496 entries).
- This is a stock OPPO/MediaTek recovery image, not a TWRP image. The ramdisk contains OPPO recovery resources under `res/themes/oppo` and the recovery executable at `/sbin/recovery`.

## Boot image header

Parsed as an Android legacy boot image header (version 0 layout):

| Field | Value |
|---|---:|
| Magic | `ANDROID!` |
| Kernel size | 9,955,378 bytes (`0x97e832`) |
| Kernel load address | `0x40080000` |
| Ramdisk size | 22,322,824 bytes (`0x1549e88`) |
| Ramdisk load address | `0x55000000` |
| Second-stage size | 0 |
| Second-stage address | `0x40f00000` (header field) |
| Tags address | `0x54000000` |
| Page size | 2048 |
| DT size field | 0 |
| OS version field | `0` |\n| Product name field | empty |
| Command line | `bootopt=64S3,32N2,64N2 buildvariant=user` |

Calculated image layout:
- Header page: offset 0, 2048 bytes.
- Kernel: offset 2048, length 9,955,378 bytes.
- Ramdisk: offset 9,959,424, length 22,322,824 bytes.

The header's second-stage size is zero, so no second-stage payload is present. The addresses are recorded as header evidence only; do not assume they are sufficient to configure a new build without corroborating build/device-tree evidence.

## Build and identity evidence

From ramdisk `prop.default`:

- Android release: `8.1.0`
- SDK: `27`
- Build ID: `O11019`
- Security patch: `2019-06-05`
- Build flavor: `full_oppo6765_18511-user`
- Manufacturer: `OPPO`
- Model/device/name: `CPH1909`
- Hardware property: `ro.product.hw=18511`
- OTA version: `CPH1909EX_11.A.24_0240_201906291420`
- Kernel ID property: `4.9.77`
- Build date: 2019-06-29

From ramdisk `project_info.txt`:

- `18511,17,3G,18520,CPH1912`

The same file maps several other project variants to CPH1909, CPH1910, and CPH1929. This is strong evidence that the recovery build contains a shared project mapping for the 18511 platform and an explicit CPH1912 entry. It does **not** make every CPH1909 property a CPH1912 property. Keep the identity discrepancy explicit until verified against the exact target firmware/device.

## Ramdisk structure and notable files

The CPIO archive contains 496 entries. Notable files include:

- `etc/recovery.fstab`
- `init.rc`
- `init.recovery.mt6765.rc`
- `prop.default` (the root `default.prop` is a symlink to this build output)
- `ueventd.rc`
- `ueventd.reserve.rc`
- `project_info.txt`
- `sbin/recovery`
- `sbin/adbd`
- `sbin/ueventd` (symlink to `../init`)
- `sbin/wmt_drv.ko`, `sbin/wlan_drv_gen4m.ko`, `sbin/wmt_chrdev_wifi.ko`
- OPPO theme assets under `res/themes/oppo`

The presence of OPPO theme assets and the vendor recovery executable indicates this is the stock OPPO recovery environment rather than TWRP.

## Stock recovery fstab evidence

The source file is `etc/recovery.fstab`; paths below are copied as observed, not proposed as a finished TWRP fstab.

Filesystem mounts:
- `system` -> `/system`, ext4, read-only, `wait,recoveryonly`
- `vendor` -> `/vendor`, ext4, read-only, `wait,recoveryonly`
- `odm` -> `/odm`, ext4, read-only, `wait,recoveryonly`
- `cache` -> `/cache`, ext4, `noatime,nosuid,nodev,noauto_da_alloc,discard wait,check`
- `userdata` -> `/data`, ext4, with `wait,check,quota,formattable,resize` and `forceencrypt=/dev/block/platform/bootdevice/by-name/metadata,`
- `protect1` -> `/vendor/protect_f`, ext4
- `protect2` -> `/vendor/protect_s`, ext4
- `nvdata` -> `/vendor/nvdata`, ext4
- `nvcfg` -> `/vendor/nvcfg`, ext4
- `persist` -> `/vendor/persist`, ext4
- `opporeserve2` -> `/opporeserve`, ext4

The fstab also has auto/vold-managed entries for `/devices/platform/externdevice*` and `/devices/platform/mt_usb*`.

Raw/emmc-style entries include:
`frp`, `nvram`, `proinfo`, `lk`, `lk2`, `para`, `boot`, `recovery`, `logo`, `expdb`, `seccfg`, `tee1`, `tee2`, `scp1`, `scp2`, `sspm_1`, `sspm_2`, `md1img`, `md1dsp`, `md1arm7`, `md3img`, `spmfw`, `boot_para`, `odmdtbo`, and `reserve2`.

Important cautions:
- This is the stock recovery's fstab, not proof that every entry should be exposed in TWRP.
- Preserve the exact `forceencrypt` line as source evidence; do not infer that TWRP decryption is supported.
- The scatter analysis separately records partition offsets/sizes. Do not infer mount flags, filesystem type, or TWRP behavior from scatter allocation data alone.
- The trailing comma in the observed `forceencrypt=...metadata,` entry is present in the source text and should not be silently normalized.

## Init and USB evidence

### `init.rc`

- Imports `/init.recovery.${ro.hardware}.rc`.
- Sets recovery paths and environment variables, creates `/sdcard`, `/system`, `/data`, `/cache`, and `/sideload`.
- Loads `/sec.ko` and creates `/dev/sec` (major 182, minor 0).
- The `on fs` section configures FunctionFS ADB at `/dev/usb-ffs/adb`.
- Legacy Android USB gadget configuration uses VID/PID `22D9:2769`.
- Starts `adbd` with `--root_seclabel=u:r:su:s0`.
- Runs e2fsck on cache and userdata, then mounts userdata ext4 at `/data`.
- Starts MobiCore, Keymaster 3.0, hwservicemanager, fuelgauged, and MediaTek Wi-Fi support services/modules.
- There is a separate console service in this stock recovery init.

### `init.recovery.mt6765.rc`

- Mounts configfs at `/config`.
- Configures gadget VID/PID `18d1:d001`.
- Creates the `ffs.adb` function.
- On `sys.usb.ffs.ready=1`, links the ADB function into the gadget configuration and binds UDC `musb-hdrc`.
- Contains EMMC/UFS preloader symlink logic gated by `ro.mtk_emmc_support=1` and `ro.mtk_ufs_booting=1`.

The ramdisk therefore contains both legacy USB gadget setup in `init.rc` and ConfigFS setup in the MT6765-specific init file. Their actual runtime interaction/order must be validated on-device; do not assume both paths are active simultaneously.

## Device node and reserve partition notes

- `ueventd.reserve.rc` mentions `/dev/block/bootdevice/by-name/opporeserve1`, `/dev/block/sdf6`, and `/dev/block/mmcblk0p4`.
- These references are distinct from the fstab's `opporeserve2` mount. Do not conflate reserve1 and reserve2.
- `ueventd.rc` is mostly generic and includes many rules unrelated to this MediaTek device; only confirmed relevant entries should be carried into a device tree.

## Implications for the CPH1912 TWRP research

1. The stock image confirms the legacy boot image parameters previously recorded: page size 2048, kernel address `0x40080000`, ramdisk address `0x55000000`, tags `0x54000000`, and command line `bootopt=64S3,32N2,64N2 buildvariant=user`.
2. The MT6765-specific init file confirms the ConfigFS ADB UDC name `musb-hdrc` and VID/PID `18d1:d001`; the stock generic init also has legacy VID/PID `22D9:2769`.
3. The stock recovery fstab confirms the listed filesystem and raw partition names and shows a metadata-backed force-encryption declaration for userdata.
4. The project mapping explicitly contains a CPH1912 entry for hardware/project 18511, while generic product properties identify CPH1909. This discrepancy remains unresolved.
5. The ramdisk contains proprietary OPPO/MediaTek services and binaries. This analysis records names and configuration evidence only; no proprietary binaries are copied into the public repository.

## Not established by this image alone

- A verified TWRP `recovery.fstab` for the current target firmware.
- Working userdata decryption in TWRP.
- The runtime block-device symlink layout on the target handset.
- Which of the two USB gadget paths wins at runtime.
- Touch/display/backlight configuration or input device mapping.
- A complete kernel source/version/compiler identification from the compressed kernel payload.
- Whether the CPH1909 product identity in properties is safe to reuse for CPH1912.

## Next useful evidence

- Compare this recovery's fstab and init files with the exact target device's live block symlinks and recovery logs when available.
- Inspect the matching stock `boot.img` and relevant vendor init/fstab files for cross-checking.
- Keep the original binary firmware files local; commit only text analysis and hashes to this public repository.
