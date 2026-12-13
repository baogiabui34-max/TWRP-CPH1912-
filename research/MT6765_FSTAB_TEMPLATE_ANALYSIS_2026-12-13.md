# MT6765 fstab.in — Source Analysis (2026-12-13)

## Provenance

User supplied preprocessor output whose source markers identify:

`vendor/mediatek/proprietary/hardware/fstab/mt6765/fstab.in`

The leading `# 1`, `# 108` and `#include`-style line markers indicate preprocessor line directives. The pasted content is therefore preprocessed output attributed to the MediaTek MT6765 fstab template, not a direct dump of a live mounted filesystem or proof of the exact generated file installed on the target.

## Filesystem mount entries

| Block path | Mount point | FS | Options / flags |
|---|---|---|---|
| `.../by-name/system` | `/system` | ext4 | `ro wait,recoveryonly` |
| `.../by-name/vendor` | `/vendor` | ext4 | `ro wait,recoveryonly` |
| `.../by-name/odm` | `/odm` | ext4 | `ro wait,recoveryonly` |
| `.../by-name/cache` | `/cache` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,discard wait,check` |
| `.../by-name/userdata` | `/data` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,errors=panic wait,check,quota,formattable,resize,forceencrypt=/dev/block/platform/bootdevice/by-name/metadata,` |
| `.../by-name/protect1` | `/vendor/protect_f` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,commit=1,nodelalloc wait,check,formattable` |
| `.../by-name/protect2` | `/vendor/protect_s` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,commit=1,nodelalloc wait,check,formattable` |
| `.../by-name/nvdata` | `/vendor/nvdata` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,discard wait,check,formattable` |
| `.../by-name/nvcfg` | `/vendor/nvcfg` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,commit=1,nodelalloc wait,check,formattable` |
| `.../by-name/persist` | `/vendor/persist` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,commit=1,nodelalloc wait,check,formattable` |
| `.../by-name/opporeserve2` | `/opporeserve` | ext4 | `noatime,nosuid,nodev,noauto_da_alloc,commit=1,nodelalloc wait,check,formattable` |

All full block paths in the supplied text use `/dev/block/platform/bootdevice/by-name/`.

## Removable storage / USB OTG

- `/devices/platform/externdevice*` -> `auto auto defaults voldmanaged=sdcard1:auto`
- `/devices/platform/mt_usb*` -> `auto vfat defaults voldmanaged=usbotg:auto`

These are vold-managed device patterns in the supplied template; they are not fixed by-name partitions.

## Raw / emmc-style entries

The template declares the following by-name block paths as `emmc` entries:

| Partition name | Mount label |
|---|---|
| frp | /persistent |
| nvram | /nvram |
| proinfo | /proinfo |
| lk | /bootloader |
| lk2 | /bootloader2 |
| para | /misc |
| boot | /boot |
| recovery | /recovery |
| logo | /logo |
| expdb | /expdb |
| seccfg | /seccfg |
| tee1 | /tee1 |
| tee2 | /tee2 |
| scp1 | /scp1 |
| scp2 | /scp2 |
| sspm_1 | /sspm_1 |
| sspm_2 | /sspm_2 |
| md1img | /md1img |
| md1dsp | /md1dsp |
| md1arm7 | /md1arm7 |
| md3img | /md3img |
| spmfw | /spmfw |
| boot_para | /boot_para |
| odmdtbo | /odmdtbo |

Each raw entry uses the form `/dev/block/platform/bootdevice/by-name/<partition> <label> emmc defaults defaults`.

## Cross-check against stock recovery image

The user-provided stock recovery ramdisk fstab analysis independently recorded the same major filesystem mounts and the same broad raw partition family. This supplied MT6765 template adds/clarifies mount options for the filesystem entries, including:

- `errors=panic` on userdata.
- `quota`, `formattable`, and `resize` on userdata.
- `commit=1,nodelalloc` on protect1, protect2, nvcfg, persist, and opporeserve2.
- `discard` on cache and nvdata.
- Vold-managed patterns for external storage and USB OTG.

The `/data` declaration again contains `forceencrypt=/dev/block/platform/bootdevice/by-name/metadata,` including a trailing comma in the supplied text. Preserve this exact source spelling in research notes; do not silently normalize it.

## Interpretation and limitations

1. This is a MediaTek MT6765 fstab template's preprocessor output, identified by its source marker. It is stronger evidence of intended platform build configuration than a guessed fstab assembled from partition names.
2. The text alone does not prove this exact template revision was used to build the particular CPH1912 firmware image, nor that the generated file on the handset is byte-for-byte identical.
3. The `recoveryonly` flags on system/vendor/odm indicate these entries are marked for recovery context in this template. Do not copy them blindly into a TWRP fstab without checking the TWRP branch and parser behavior.
4. The raw `emmc` entries are declarations from the source template, not a recommendation to expose every partition as a user-facing TWRP mount or backup target.
5. The template does not establish the live symlink targets, actual filesystem state, encryption keys, successful decryption support, or safe formatting behavior.
6. The template does not resolve the previously recorded discrepancy between scatter userdata allocation (8 GiB) and an earlier live TWRP observation reporting roughly 22 GiB free.

## Practical value for CPH1912 research

- Confirms the expected by-name namespace used in this MT6765 fstab template.
- Provides exact mount option evidence for the filesystem partitions.
- Corroborates the stock recovery fstab's partition naming and mount layout.
- Gives a useful source reference for later comparison with the exact target firmware's generated fstab and live block-device links.

Do not treat this file alone as a final TWRP fstab. Keep it as source evidence and compare it against the target's exact firmware and recovery runtime before making device-tree changes.
