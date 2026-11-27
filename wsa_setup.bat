@echo off
setlocal

set "ZIP_NAME=WSA_2407.40000.4.0_x64_Release-Nightly-with-magisk-30.6.30600.-stable-GApps-13.0-NoAmazon.zip"
set "ZIP_URL=https://github.com/yutajp2026/WSAWithGApps/releases/download/pre-2026.11.26/%ZIP_NAME%"
set "ZIP_PATH=%TEMP%\%ZIP_NAME%"
set "DEST=C:\Program Files"

rem Relaunch this script with administrator privileges when needed.
net session >nul 2>&1
if errorlevel 1 (
	powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
	exit /b
)

echo Downloading %ZIP_NAME%...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%ZIP_URL%' -OutFile '%ZIP_PATH%' -UseBasicParsing; Expand-Archive -LiteralPath '%ZIP_PATH%' -DestinationPath '%DEST%' -Force } catch { Write-Error $_; exit 1 }"
if errorlevel 1 (
	echo Download or extraction failed.
	pause
	exit /b 1
)

echo Extraction completed in "%DEST%".
pause
endlocal
