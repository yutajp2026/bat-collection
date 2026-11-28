@echo off

title %0

setlocal

set "ZIP_NAME=WSA_2407.40000.4.0_x64_Release-Nightly-with-magisk-30.6.30600.-stable-GApps-13.0-NoAmazon.zip"
set "ZIP_URL=https://github.com/yutajp2026/WSAWithGApps/releases/download/pre-2026.11.26/%ZIP_NAME%"
set "ZIP_PATH=%TEMP%\%ZIP_NAME%"
set "DEST=C:\Program Files"
set "RUN_BAT=%DEST%\WSA_2407.40000.4.0_x64_Release-Nightly-with-magisk-30.6(30600)-stable-GApps-13.0-NoAmazon\Run.bat"

net session >nul 2>&1
if errorlevel 1 (
	powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
	exit /b
)

echo Downloading %ZIP_NAME%...
curl.exe --fail --location --output "%ZIP_PATH%" "%ZIP_URL%"
if errorlevel 1 (
	echo Download failed.
	pause
	exit /b 1
)

tar.exe -xf "%ZIP_PATH%" -C "%DEST%"
if errorlevel 1 (
	echo Extraction failed.
	pause
	exit /b 1
)

echo Extraction completed in "%DEST%".
if not exist "%RUN_BAT%" (
	echo Run.bat not found: "%RUN_BAT%"
	pause
	exit /b 1
)

title %RUN_BAT%
call "%RUN_BAT%"
if errorlevel 1 (
	echo Run.bat failed.
	pause
	exit /b 1
)

endlocal
