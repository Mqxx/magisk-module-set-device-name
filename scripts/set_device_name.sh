#!/bin/sh
read -p "Enter new device name: " NEWNAME
[ -z "$NEW_NAME" ] && echo "Aborted." && exit 1

echo ""
echo "Applying new device name: $NEW_NAME"

adb shell su -c "echo '$NEW_NAME' > /data/adb/modules/set_device_name/device_name.txt"
adb shell su -c "sh /data/adb/modules/set_device_name/action.sh"

echo ""
echo "Done. Reboot not necessary."
