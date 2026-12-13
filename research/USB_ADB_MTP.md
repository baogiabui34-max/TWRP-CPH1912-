# Stock recovery USB, ADB and MTP findings

Recovered from saved CPH1912 recovery-ramdisk and device-tree terminal transcripts.

## Stock recovery USB behavior
The captured `init.rc` used legacy Android USB gadget paths:
- `/sys/class/android_usb/android0`
- FunctionFS mounted at `/dev/usb-ffs/adb`
- ADB function alias `adb`
- Vendor/product IDs recorded as `22D9:2769` in one section

The captured `init.recovery.mt6765.rc` also configured ConfigFS:
- Gadget path `/config/usb_gadget/g1`
- ADB function `ffs.adb`
- UDC name `musb-hdrc`
- IDs `18d1:d001` in the initial setup and ADB-ready event

The stock ramdisk therefore contains both legacy USB gadget references and ConfigFS-based setup in different init sections. Do not combine or copy these blindly; determine which init path is active in the recovery build.

## Prior custom recovery observations
A saved device-tree transcript referenced:
- `init.recovery.usb.rc`
- `init.recovery.usb.rc.before-mtp-cleanup`
- `TW_EXCLUDE_DEFAULT_USB_INIT := true` in the old BoardConfig
- MTP and ADB gadget functions configured under ConfigFS

A prior booted TWRP test in project history had ADB working, while MTP was reported disabled in the log. That is a test observation, not proof that the archived USB scripts are correct for the current scaffold.

## Follow-up
- Select one USB initialization strategy compatible with the chosen TWRP branch and kernel.
- Confirm the actual UDC/controller path on device.
- Test ADB first, then MTP separately.
- Avoid duplicate init actions that race over gadget state.
