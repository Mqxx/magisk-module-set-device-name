# Set Device Name (Fire OS)
Magisk module for Amazon Fire TV Stick to persistently set the device name on boot.
Solves the problem of Amazon resetting the name after every reboot.

## Features
- Sets the device name on every boot (survives reboots & OTA updates)
- Apply immediately without reboot (via ▸ in Magisk Manager)
- Simply edit `device_name.txt` to change the name

## Installation
1. Download [set_device_name.zip](https://github.com/Mqxx/magisk-module-set-device-name/releases/latest) from the releases section
2. Push to device: `adb push set_device_name.zip /sdcard/`
3. Install: `adb shell su -c "magisk --install-module /sdcard/set_device_name.zip"`
4. Reboot: `adb reboot`

## Changing the Name
### Via `scripts/set_name.cmd` / `scripts/set_name.sh` (recommended)
```
# Windows:
scripts/set_name.cmd

# Linux/Mac:
chmod +x scripts/set_name.sh && ./scripts/set_name.sh
```

### Via ADB command
```
adb shell su -c "echo 'New Name' > /data/adb/modules/set_device_name/device_name.txt"
adb shell su -c "sh /data/adb/modules/set_device_name/action.sh"
```

### Via File Manager (Mixplorer, Solid Explorer)
Edit `/data/adb/modules/set_device_name/device_name.txt` -> save -> tap ▸ in Magisk Manager

## Requirements
- Fire OS 7/8
- Unlocked bootloader
- Magisk 28+

## Uninstall
```
adb shell su -c "rm -rf /data/adb/modules/set_device_name"
adb reboot
```
