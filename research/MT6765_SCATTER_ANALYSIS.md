# MT6765 Scatter Analysis — CPH1912 Evidence

## Source and scope

- Uploaded source: `MT6765_Android_scatter.txt`
- Parsed length: 750 lines.
- Scatter header: `config_version: V1.1.2`
- Platform: `MT6765`
- Project: `oppo6765_18511`
- Storage: `EMMC`
- Boot channel: `MSDC_0`
- Block size: `0x20000`

This is direct evidence from the uploaded scatter file. It is a partition-layout reference, not proof that every listed image is present in the downloaded firmware package or that every partition should be mounted by recovery.

## Key partitions

All offsets and sizes below are copied from the scatter's `linear_start_addr` and `partition_size` fields. Hexadecimal values are retained to avoid rounding or unit ambiguity.

| Partition | Image filename | Start | Size |
|---|---|---:|---:|
| recovery | recovery.img | 0x108000 | 0x4000000 |
| para | NONE | 0x4108000 | 0x80000 |
| opporeserve1 | NONE | 0x4188000 | 0x800000 |
| opporeserve2 | opporeserve2.img | 0x4988000 | 0x4000000 |
| expdb | NONE | 0x8a88000 | 0x1400000 |
| nvcfg | NONE | 0x9f88000 | 0x2000000 |
| nvdata | NONE | 0xbf88000 | 0x4000000 |
| metadata | NONE | 0xff88000 | 0x2000000 |
| protect1 | NONE | 0x11f88000 | 0x800000 |
| protect2 | NONE | 0x12788000 | 0x878000 |
| persist | NONE | 0x13800000 | 0x3000000 |
| proinfo | NONE | 0x16a00000 | 0x300000 |
| boot | boot.img | 0x24a00000 | 0x2000000 |
| odmdtbo | odmdtbo.img | 0x27a00000 | 0x1000000 |
| odm | odm.img | 0x29800000 | 0x10000000 |
| vendor | vendor.img | 0x39800000 | 0x54000000 |
| system | system.img | 0x8d800000 | 0x10d000000 |
| cache | cache.img | 0x19a800000 | 0x10000000 |
| userdata | userdata.img | 0x1aa800000 | 0x200000000 |

## Other notable entries

- `preloader`: region `EMMC_BOOT1_BOOT2`, start `0x0`, size `0x80000`, file `preloader_oppo6765_18511.bin`.
- `lk` and `lk2`: both refer to `lk.img`, at `0x24000000` and `0x24500000`.
- `tee1` and `tee2`: both refer to `tee.img`.
- `scp1` and `scp2`: both refer to `scp.img`.
- `sspm_1` and `sspm_2`: both refer to `sspm.img`.
- The scatter also lists protected/invisible partitions including `frp`, `seccfg`, `nvram`, `proinfo`, `nvcfg`, `nvdata`, `persist`, and modem/firmware partitions.

## Recovery-relevant conclusions

1. The scatter explicitly identifies the MTK project as `oppo6765_18511`, matching the hardware project identifier previously associated with the CPH1912 target.
2. The recovery partition begins at `0x108000` and is declared as `0x4000000` bytes (64 MiB).
3. The boot partition is declared at `0x24a00000`, size `0x2000000` bytes (32 MiB).
4. The scatter names the main filesystem images `system.img`, `vendor.img`, `odm.img`, `cache.img`, and `userdata.img`.
5. This file alone does not define the correct TWRP fstab syntax, filesystem mount options, encryption flags, or Linux block-device symlinks. Those must be checked against stock recovery fstab/init files and live device evidence.

## Important discrepancy to investigate

The scatter declares `userdata` size `0x200000000` (8 GiB). Earlier project notes mention a live TWRP `/data` observation with about 22 GiB free. These figures do not obviously agree. Do not silently reconcile them or copy the scatter's userdata size into a device-tree assumption without checking whether the earlier live observation, this firmware package, and the same device/partition map refer to the same build and storage layout.

## Safety and provenance notes

- Do not flash partitions based only on this text analysis.
- Do not copy the complete scatter partition list into `recovery.fstab`; many entries are raw, protected, invisible, or not intended to be mounted.
- Keep this scatter as CPH1912-target project evidence. Any CPH1909 donor information must remain separately labeled.
- Original uploaded file remains the source of truth for exact fields; this note is an extracted analysis, not a replacement binary/firmware artifact.
