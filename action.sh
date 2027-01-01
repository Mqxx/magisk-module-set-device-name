#!/system/bin/sh
MODDIR=$(dirname "$0")

STATE=$(getenforce)

DEVICE_NAME_FILE="$MODDIR/device_name.txt"
DEVICE_NAME=$(cat "$DEVICE_NAME_FILE" 2>/dev/null)

if [ -n "$DEVICE_NAME" ]; then
  setenforce 0
  settings put global device_name "$DEVICE_NAME"
  if [ "$STATE" = "Enforcing" ]; then
    setenforce 1
  fi
  echo "Device name set: $DEVICE_NAME"
else
  echo "device_name.txt is empty or not found"
fi
