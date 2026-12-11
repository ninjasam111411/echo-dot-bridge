@echo off
title Install mtkclient
echo Installing mtkclient (the MediaTek flashing/exploit tool)...
echo.
pip install mtkclient
echo.
echo If the Dot is not detected later, install the UsbDk USB driver from:
echo    https://github.com/daynix/UsbDk/releases
echo.
echo Next: wire the Dot test points, connect it, then run check-device.bat
pause
