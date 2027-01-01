@echo off
setlocal

where adb >nul 2>&1
if %errorlevel% neq 0 (
  echo [ERROR] adb not found in PATH.
  echo Make sure adb is installed and added to your system PATH.
  goto :end
)

set /p NEW_NAME=Enter new device name: 

if "%NEW_NAME%"=="" (
  echo Aborted.
  goto :end
)

echo.
echo Applying new device name: %NEW_NAME%

adb shell su -c "echo %NEW_NAME% > /data/adb/modules/set_device_name/device_name.txt"
adb shell su -c "sh /data/adb/modules/set_device_name/action.sh"

echo.
echo Done. Reboot not necessary.
:end
echo.
pause
endlocal
