#!/bin/sh

if ! command -v adb > /dev/null 2>&1; then
  echo "[ERROR] adb not found in PATH."
  echo "Make sure adb is installed and added to your system PATH."
  exit 1
fi

read -p "Enter new device name: " NEW_NAME

if [ -z "$NEW_NAME" ]; then
  echo "Aborted."
  exit 0
fi

echo ""
echo "Applying new device name: $NEW_NAME"

adb shell su -c "echo '$NEW_NAME' > /data/adb/modules/set_device_name/device_name.txt"
adb shell su -c "sh /data/adb/modules/set_device_name/action.sh"

echo ""
echo "Done. Reboot not necessary."
echo ""
read -p "Press Enter to exit..."   
