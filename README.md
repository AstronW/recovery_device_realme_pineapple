# OrangeFox Recovery Tree for realme `pineapple` Devices (`fox_16.0`)

Forked from [`realme-GT-Neo6-Development/recovery_device_realme_pineapple`](https://github.com/realme-GT-Neo6-Development/recovery_device_realme_pineapple) (`twrp-16.0` branch) with fixes for **OrangeFox R12.0 (`fox_16.0` / Android 16 base)** boot and **Android 17** decryption.

Platforms included under realme's codename `pineapple`:
- Qualcomm Snapdragon 8 Gen 3 (`SM8650`)
- Qualcomm Snapdragon 8s Gen 3 (`SM8635`)
- Qualcomm Snapdragon 7+ Gen 3 (`SM7675`)

Target devices:
- **realme GT Neo6 SE (`bale_se` / `RMX3850` / `RE5C39L1`)** — *verified on LineageOS 24 (Android 17)*
- realme GT5 Pro (`enzo` / `RMX3888` / `RE5C37`)
- realme GT Neo6 (`bale` / `RMX3852` / `RE5C46L1`)
- realme GT6 Global (`bale` / `RMX3851` / `RE5CA6L1`)
- realme GT6T (`bale` / `RMX3853` / `RE606FL1`)
- realme GT6 CN (`divo` / `RMX3800` / `RE5C4FL1`)

*(Note: Builds in Releases are tested on realme GT Neo6 SE `RMX3850` running Android 17 / LineageOS 24; other `pineapple` variants are expected to work but untested.)*

## Features & Fixes in `fox-16.0`

Works (verified on `RMX3850` / Android 17):
- ADB, Fastbootd, Display, Touch, Vibrator/Haptics, USB OTG, Sideload, Flashing
- **User data decryption on Android 17** (PIN/FBE + metadata decryption + `/sdcard` access)

Key fixes over upstream `twrp-16.0`:
- Move `prepdecrypt.sh` and `prepdecrypt.rc` from `/odm` to `/system` so `Process_Fstab` mounting the ROM's `/odm` partition right after `twrp.modules.loaded=true` no longer masks `/odm/bin/prepdecrypt.sh`
- Wait for `/vendor` to unmount (and for `qseecomd` listeners) before starting any ramdisk `/vendor` HALs (`gatekeeper`, `secure_element`, `weaver_nxp`, `vibrator`, `ssgtzd`, `health`, `keymint-qti`), preventing `EBUSY` `/vendor` unmount lockups during `Process_Fstab`
- Store OrangeFox settings and themes in `/data/recovery/Fox/` (`OF_USE_DATA_RECOVERY_FOR_SETTINGS=1`) so language/theme preferences persist across reboots without writing to `/persist`
- Declare `android.se.omapi` (`ISecureElementService/default`) in `recovery-device.xml` so `se_omapi` registers cleanly with `servicemanager` for `weaver_nxp`
- Remove obsolete `FOX_USE_NANO_EDITOR=1` flag for `fox_16.0`
- Tune `TW_MAX_BRIGHTNESS` (`4094`) and `TW_CUSTOM_CPU_TEMP_PATH` (`thermal_zone10` / `cpuss-0`) for `bale_se` (`RMX3850`)

Notes:
- After flashing an Android 17 Virtual A/B full OTA/ROM zip in recovery, boot into Android once to let snapshot merge complete before flashing another OTA.
- OTA updates will not work if you flashed via the standard full mode in Fastboot Firmware Flasher (use its Super flasher mode instead).

## Building (OrangeFox `fox_16.0`)

```bash
mkdir orangefox_16 && cd orangefox_16
repo init --depth=1 -u https://gitlab.com/OrangeFox/Manifest.git -b fox_16.0
repo sync -c -j4 --no-clone-bundle --no-tags

git clone --depth=1 -b fox-16.0 https://github.com/AstronW/recovery_device_realme_pineapple.git device/realme/pineapple

export FOX_BUILD_DEVICE=pineapple
source build/envsetup.sh
lunch twrp_pineapple-bp2a-eng
mka adbd recoveryimage
```

## Flashing

```bash
# Flash both recovery slots so switching A/B slots keeps the updated recovery
fastboot flash recovery_a OrangeFox-R12.0-Unofficial-pineapple.img
fastboot flash recovery_b OrangeFox-R12.0-Unofficial-pineapple.img
fastboot reboot recovery
```

Or flash `OrangeFox-R12.0-Unofficial-pineapple.zip` directly inside an existing custom recovery.

## Credits
- [OrangeFox Recovery Project](https://gitlab.com/OrangeFox)
- [`realme-GT-Neo6-Development`](https://github.com/realme-GT-Neo6-Development/recovery_device_realme_pineapple) / [`realme-pineapple-devs`](https://github.com/realme-pineapple-devs/recovery_device_realme_pineapple) / MisterZtr
