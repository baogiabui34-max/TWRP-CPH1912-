# Stock boot.img Analysis — 2026-12-13

## Source and handling

- User-provided source: `boot.img`
- File size: 11,265,648 bytes (about 10.74 MiB).
- SHA-256: `5827bbd78eedae6533efb6521ec95d17fd2e3c494921ea546c2643a404a10ce3`.
- The image was parsed as an Android legacy boot image (header version 0 layout).
- The ramdisk was gzip-decompressed and its CPIO archive enumerated.
- The proprietary image and extracted binaries are not included in this public repository.

## Boot image header

| Field | Value |
|---|---:|
| Magic | `ANDROID!` |
| Kernel size | 9,955,378 bytes (`0x97e832`) |
| Kernel load address | `0x40080000` |
| Ramdisk size | 1,300,642 bytes (`0x13d8a2`) |
| Ramdisk load address | `0x55000000` |
| Second-stage size | 0 |
| Second-stage address field | `0x40f00000` |
| Tags address | `0x54000000` |
| Page size | 2048 |
| Legacy unused field | 0 |
| OS version field | 0 |
| Command line | `bootopt=64S3,32N2,64N2 buildvariant=user` |

Calculated layout:
- Header page: offset 0, 2048 bytes.
- Kernel: offset 2048, length 9,955,378 bytes.
- Ramdisk: offset 9,959,424, length 1,300,642 bytes.
- Appended DTB begins after the compressed kernel stream, inside the kernel payload allocation.

## Kernel comparison with stock recovery.img

The compressed kernel payload in this `boot.img` is **byte-for-byte identical** to the compressed kernel payload extracted from the user-provided `recovery.img`.

| Evidence | boot.img | recovery.img |
|---|---:|---:|
| Kernel payload size | 9,955,378 bytes | 9,955,378 bytes |
| Compressed kernel SHA-256 | `1d6576fd21e634268f89c560a6f82520343fd8cc838752e1c9cbef81bd57f218` | Same |
| Byte comparison | Identical | Identical |

The gzip stream expands to 27,488,264 bytes. The decompressor reports 92,534 bytes of trailing data, beginning with the flattened device tree magic `d00dfeed`. This is the appended DTB.

## Appended DTB

- DTB size: 92,534 bytes (`0x16976`).
- DTB SHA-256: `d50f5da583d5fed639980b9b3fff8f4c34920fb0271f76812352e86a43fa1f73`.
- Root `model`: `MT6765`.
- Root `compatible`: `mediatek,MT6765`.
- `/chosen/bootargs`:
  `console=tty0 console=ttyS0,921600n1 root=/dev/raminitrd=0x45000000,0x200000 loglevel=8 androidboot.selinux=permissive`

The DTB hash matches the previously recorded DTB hash from the earlier CPH1909/CPH1912 comparison. This confirms the same DTB binary is present in this boot image; it does not by itself prove every hardware configuration or firmware component is interchangeable.

## Boot ramdisk

- Compressed ramdisk: 1,300,642 bytes.
- Gzip-decompressed CPIO payload: 2,836,736 bytes.
- CPIO entries: 40 entries before `TRAILER!!!`.
- Compressed ramdisk SHA-256: `e6cee091cb64b58f306cf30864b9ba2630578a8e1714b64ab9e3b49002db23b4`.
- Decompressed CPIO SHA-256: `c0565ba974e72228d9a70afe2a2f151b8b98f0366bcc9df0379f90babd442443`.

Notable entries:
- `init` (1,894,064 bytes)
- `init.rc`
- `init.environ.rc`
- `init.usb.rc`
- `init.usb.configfs.rc`
- `init.oppo.debug.rc`
- `init.oppo.engineermode.rc`
- `init.oppo.reserve.rc`
- `ueventd.rc`
- `ueventd.reserve.rc`
- `fstab.enableswap`
- `lib/modules/fpsgo.ko`
- `sbin/charger`

Notable symlinks:
- `default.prop -> system/etc/prop.default`
- `etc -> /system/etc`
- `charger -> /sbin/charger`
- `d -> /sys/kernel/debug`
- `sdcard -> /storage/self/primary`
- `sbin/ueventd -> ../init`
- `sbin/watchdogd -> ../init`

The ramdisk does not contain a normal device-specific `fstab` file. `fstab.enableswap` is present, but it is not a replacement for the device's main fstab.

## Init import chain and vendor dependency

The root `init.rc` imports, in order:

1. `/init.environ.rc`
2. `/init.usb.rc`
3. `/init.${ro.hardware}.rc`
4. `/vendor/etc/init/hw/init.${ro.hardware}.rc`
5. `/init.usb.configfs.rc`
6. `/init.${ro.zygote}.rc`

This makes the vendor partition an important source for the device-specific init configuration. The boot ramdisk itself does not provide the full device fstab or all hardware init actions.

## USB evidence from boot ramdisk

- `init.usb.rc` sets `sys.usb.configfs=0` on boot.
- The legacy USB path uses `/sys/class/android_usb/android0`.
- The legacy ADB-only fallback sets VID/PID `18d1:4EE7`.
- The file comments that ADB is controlled via property triggers in the platform USB init file.
- `init.usb.configfs.rc` contains ConfigFS handlers for ADB, MTP, PTP, accessory, audio source and MIDI configurations.
- ConfigFS handlers bind the gadget through the property `${sys.usb.controller}`.

The stock recovery ramdisk had a separate MT6765-specific ConfigFS setup with UDC `musb-hdrc` and VID/PID `18d1:d001`. Do not assume the boot-mode USB properties and recovery-mode USB properties are identical. Runtime selection depends on the imported vendor/platform init and property values.

## What this adds to CPH1912 TWRP research

1. Confirms the stock boot and stock recovery images use the exact same compressed kernel payload.
2. Confirms the DTB appended to boot has SHA-256 `d50f5da...`, matching the previously recorded DTB hash.
3. Confirms the boot image uses a much smaller ramdisk than the stock recovery image; their ramdisks serve different boot environments and must not be conflated.
4. Shows the boot ramdisk delegates device-specific init to `/init.${ro.hardware}.rc` and `/vendor/etc/init/hw/init.${ro.hardware}.rc`.
5. Shows why the vendor image is useful for further research, but the whole vendor partition does not need to be uploaded just to continue: a small targeted set of text files can provide the next evidence.

## Not established by this image alone

- The exact runtime value of `ro.hardware` and the resolved imported init filenames.
- The contents of the vendor init files or the final vendor fstab.
- Actual boot-mode USB controller property values and the active gadget path.
- A verified TWRP fstab, encryption support, or mount behavior.
- Whether all vendor blobs are necessary for a recovery build.

## Suggested targeted vendor files

If the full `vendor.img` is too large, prioritize extracting only text/configuration files from the matching stock firmware:

- `vendor/etc/fstab*`
- `vendor/etc/recovery.fstab` (if present)
- `vendor/etc/init/hw/init.*.rc`
- `vendor/etc/init/*.rc`
- `vendor/build.prop` or `vendor/etc/build.prop` (whichever exists)
- `vendor/ueventd*.rc` (if present)

Keep the exact paths and filenames when sharing. Do not upload the full proprietary vendor image to the public repository; record text-derived findings and hashes instead.
