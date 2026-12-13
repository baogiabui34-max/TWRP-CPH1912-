# Stock firmware, recovery and partition observations

Recovered from saved terminal transcripts from October–November 2026.

## Firmware files previously present on the old PC
The transcripts referenced these local files:
- `/mnt/c/Users/Bao_User/Downloads/recovery.img`
- `/mnt/c/Users/Bao_User/Downloads/tool root v1(mtk)/rom/boot.img`
- `/mnt/c/Users/Bao_User/Downloads/tool root v1(mtk)/rom/recovery.img`
- `/mnt/c/Users/Bao_User/Downloads/tool root v1(mtk)/rom/vendor.img`
- `/mnt/c/Users/Bao_User/Downloads/tool root v1(mtk)/SP_Flash_Tool_v5.1924_Win/scatter.txt`

These are historical local paths, not files included in this repository.

## Recovery image header captured by unpack_bootimg
One transcript recorded:
| Field | Captured value |
|---|---:|
| Magic | `ANDROID!` |
| Header version | 0 |
| Kernel size | 9,955,378 bytes |
| Kernel load address | `0x40080000` |
| Ramdisk size | 22,322,824 bytes |
| Ramdisk load address | `0x55000000` |
| Second stage size | 0 |
| Second stage load address | `0x40f00000` |
| Tags load address | `0x54000000` |
| Page size | 2048 |
| Command line | `bootopt=64S3,32N2,64N2 buildvariant=user` |

Treat these as values captured from the recovery image analyzed in that session. Confirm that image is the exact CPH1912 firmware/revision intended for the build before reusing them.

## Stock recovery ramdisk observations
The extracted stock `init.rc` referenced:
- `/dev/block/platform/bootdevice/by-name/userdata` mounted at `/data`
- `/dev/block/platform/bootdevice/by-name/cache`
- `e2fsck` against cache and userdata
- `/system` and `/vendor` mounts via by-name paths in the recovery fstab

The captured recovery fstab included ext4 entries for system, vendor, odm, cache, userdata, protect1, protect2, nvdata, nvcfg, persist and opporeserve2, plus raw/emmc-style entries for partitions including frp, nvram, proinfo, lk, lk2, para, boot, recovery, logo, expdb, seccfg, tee1/tee2, scp1/scp2, sspm_1/sspm_2, md1img, md1dsp, md1arm7, md3img, spmfw, boot_para and odmdtbo.

This is a transcription of an extracted stock fstab. It is not yet a reviewed TWRP fstab: mount points, flags, encryption handling and partition labels must be checked against the exact target firmware and TWRP fstab syntax before adoption.

## Known device-specific notes from other project records
- A previous scatter analysis recorded recovery start `0x108000` and size `0x4000000`.
- The same analysis recorded opporeserve1 start `0x4188000` and size `0x800000`.
- A previous live TWRP test recorded userdata as ext4 at `/dev/block/mmcblk0p38`.

These are separate historical observations and should not be combined blindly. Verify partition names and offsets from the exact scatter and live device mapping before setting BoardConfig partition size or fstab paths.
