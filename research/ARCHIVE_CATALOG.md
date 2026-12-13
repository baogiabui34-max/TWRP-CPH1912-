# Recovered text-file archive catalog

A Library inventory on 2026-12-13 returned 87 text/Markdown/JSON-style items in the filtered listing (including a profile-transfer JSON). Most project logs were named `Văn bản đã dán...` and dated from 2026-10-21 through 2026-12-03.

This catalog is a discovery index, not a claim that every file has been fully read or imported. Several search hits point to multiple chunks of the same large transcript, so filenames can repeat in search results.

## High-priority CPH1912 / TWRP sources identified

| Saved Library filename | Date in filename | Known subject |
|---|---|---|
| `Văn bản đã dán (1)(20261024-064631).txt` | 2026-10-24 | Old device tree dump, mkbootimg help, BoardConfig/product files, workflow, kernel hashes and build paths |
| `Văn bản đã dán (1)(20261024-063241).txt` | 2026-10-24 | Recovery display/touch/storage and device bring-up observations |
| `Văn bản đã dán (1)(20261024-064043).txt` | 2026-10-24 | Additional device-tree / recovery investigation |
| `Văn bản đã dán (1)(20261024-074324).txt` | 2026-10-24 | MT6765 partition and block-device research |
| `Văn bản đã dán (1)(20261023-055851).txt` | 2026-10-23 | Earlier device-tree and recovery notes |
| `Văn bản đã dán (1)(20261103-113810).txt` | 2026-11-03 | Recovery ramdisk, init.rc, block paths and boot image header |
| `Văn bản đã dán (1)(20261103-113922).txt` | 2026-11-03 | Kernel extraction and USB/ADB/ConfigFS observations |
| `Văn bản đã dán (1)(20261128-033840).txt` | 2026-11-28 | Large 485-line CPH1909 donor + CPH1912 stock recovery ramdisk analysis |
| `Văn bản đã dán (1)(20261128-032923).txt` | 2026-11-28 | Related recovery / partition research |
| `Văn bản đã dán (1)(20261129-140538).txt` | 2026-11-29 | MT6765 / partition / firmware follow-up |
| `Văn bản đã dán (1)(20261129-141059).txt` | 2026-11-29 | Product properties and firmware research |
| `Văn bản đã dán (1)(20261203-111530).txt` | 2026-12-03 | Recent WSL / device-tree project logs |
| `Văn bản đã dán (1)(20261203-113357).txt` | 2026-12-03 | Recent project terminal output |
| `Văn bản đã dán (1)(20261203-113727).txt` | 2026-12-03 | Recent project terminal output |
| `Văn bản đã dán (1)(20261203-114215).txt` | 2026-12-03 | Recent project terminal output |
| `Văn bản đã dán (1)(20261203-115031).txt` | 2026-12-03 | Recent project terminal output |

## Handling rules
1. Preserve original logs before deriving cleaned configuration files.
2. Record the exact source filename and date for every extracted fact.
3. Separate CPH1912 stock evidence from CPH1909 donor material.
4. Separate measured values from assumptions and copied configuration.
5. Do not upload private identifiers, account exports, passwords, tokens or unrelated personal data.
6. Do not publish proprietary firmware/kernel binaries without checking rights and provenance.
7. Keep unresolved values marked TODO until verified against the exact target firmware or a live device.

## Remaining review work
The listed sources have not all been fully inspected. In particular, review the October 21–26 files for early partition discoveries and the November 28–December 3 files for later bring-up changes and failed experiments. Do not infer that a file is irrelevant merely because its filename is generic.
