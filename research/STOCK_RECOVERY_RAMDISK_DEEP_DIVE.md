# CPH1912 stock recovery ramdisk — deeper findings

Recovered from the saved terminal transcript:
`Văn bản đã dán (1)(20261128-033840).txt` (485 lines).

**Important provenance distinction:** the transcript contains both a CPH1909 donor TWRP fstab and a separately extracted CPH1912 stock recovery ramdisk. Do not mistake donor-tree paths or flags for verified CPH1912 stock values.

## CPH1912 stock recovery fstab paths captured in the transcript

The extracted `etc/recovery.fstab` listed these filesystem mounts:

| Partition label | Mount point | Filesystem |
|---|---|---|
| system | /system | ext4 |
| vendor | /vendor | ext4 |
| odm | /odm | ext4 |
| cache | /cache | ext4 |
| userdata | /data | ext4 |
| protect1 | /vendor/protect_f | ext4 |
| protect2 | /vendor/protect_s | ext4 |
| nvdata | /vendor/nvdata | ext4 |
| nvcfg | /vendor/nvcfg | ext4 |
| persist | /vendor/persist | ext4 |
| opporeserve2 | /opporeserve | ext4 |

The same extracted file listed raw/emmc-style partitions including frp, nvram, proinfo, lk, lk2, para, boot, recovery, logo, expdb, seccfg, tee1/tee2, scp1/scp2, sspm_1/sspm_2, md1img, md1dsp, md1arm7, md3img, spmfw, boot_para, odmdtbo and reserve2.

The captured block paths use:
`/dev/block/platform/bootdevice/by-name/<partition>`

These are historical extraction results. Confirm the active fstab from the exact firmware and live device before using any entry in a TWRP fstab. Mount flags, encryption behavior and whether a partition should be exposed in the UI still need review.

## Stock init.rc observations

The transcript's grep output showed:
- `/data` mounted as ext4 from `/dev/block/platform/bootdevice/by-name/userdata`.
- FunctionFS ADB mounted at `/dev/usb-ffs/adb`.
- Legacy Android USB gadget path `/sys/class/android_usb/android0`.
- ADB vendor/product IDs `22D9:2769` in the legacy path.
- ADB daemon launched from `/sbin/adbd`.

## init.recovery.mt6765.rc observations

The captured ConfigFS path used:
- Gadget: `/config/usb_gadget/g1`
- Function: `ffs.adb`
- UDC: `musb-hdrc`
- ConfigFS VID/PID: `18d1:d001`
- ADB-ready trigger: `sys.usb.ffs.ready=1`

The ramdisk contains both legacy Android USB gadget setup and ConfigFS setup in different init sections. Determine which path is active in the chosen recovery build; do not merge both scripts without testing.

## Boot image header captured in the same transcript

| Field | Captured value |
|---|---:|
| Magic | ANDROID! |
| Header version | 0 |
| Kernel size | 9,955,378 bytes |
| Kernel load | 0x40080000 |
| Ramdisk size | 22,322,824 bytes |
| Ramdisk load | 0x55000000 |
| Second stage size | 0 |
| Tags load | 0x54000000 |
| Page size | 2048 |
| Cmdline | bootopt=64S3,32N2,64N2 buildvariant=user |

These values were captured from the recovery image analyzed in that session. Verify the image identity/revision before reusing them.

## Related kernel extraction observation

The same transcript shows:
`gzip: decompression OK, trailing garbage ignored`

The uncompressed payload was identified as ARM64 Linux 4.9.77+, built with Linaro GCC 6.3.1 on 2019-06-29. The trailing-data warning means the extracted payload may include appended data; this output alone does not prove the DTB packaging format.

## CPH1909 donor fstab warning

The transcript also includes a CPH1909 donor TWRP fstab with entries such as:
- `/data` using an `encryptable=...` flag
- `/cache`, `/boot`, `/recovery`, `/vendor`
- protect1/protect2, nvdata/nvcfg, persist, nvram, proinfo, lk/lk2, tee1/tee2
- external SD at `/dev/block/mmcblk1p1` and USB OTG at `/dev/block/sda1`

This donor fstab is reference material only. It is not a verified CPH1912 fstab and must not be copied wholesale.
