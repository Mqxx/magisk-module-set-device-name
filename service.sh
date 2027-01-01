#!/system/bin/sh
sleep 30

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
fi
