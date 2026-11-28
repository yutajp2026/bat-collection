@echo off

title %0

setlocal

set "ZIP_NAME=WSA_2407.40000.4.0_x64_Release-Nightly-with-magisk-30.6.30600.-stable-GApps-13.0-NoAmazon.zip"
set "ZIP_URL=https://github.com/yutajp2026/WSAWithGApps/releases/download/pre-2026.11.26/%ZIP_NAME%"
set "ZIP_PATH=%TEMP%\%ZIP_NAME%"
set "DEST=C:\Program Files"

net session >nul 2>&1
if errorlevel 1 (
	powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
	exit /b
)

if not exist "%ZIP_PATH%" (
	echo Downloading %ZIP_NAME%...
	curl.exe --fail --location --output "%ZIP_PATH%" "%ZIP_URL%"
	if errorlevel 1 (
		del /q "%ZIP_PATH%" >nul 2>&1
		echo Download failed.
		pause
		exit /b 1
	)
) else (
	echo Using existing archive: "%ZIP_PATH%"
)

set "RUN_REL="
for /f "delims=" %%F in ('tar.exe -tf "%ZIP_PATH%" ^| findstr.exe /i /e /c:"Run.bat"') do if not defined RUN_REL set "RUN_REL=%%F"
if not defined RUN_REL (
	echo Run.bat was not found in the release archive.
	pause
	exit /b 1
)

echo Shutting down WSA before replacing its files...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; if (Get-Command WsaClient -ErrorAction SilentlyContinue) { Start-Process WsaClient -Wait -ArgumentList '/shutdown'; Stop-Process -Name WsaClient -ErrorAction SilentlyContinue }"
if errorlevel 1 (
	echo Could not shut down WSA. No files were extracted.
	pause
	exit /b 1
)

tar.exe -xf "%ZIP_PATH%" -C "%DEST%"
if errorlevel 1 (
	echo Extraction failed. Make sure WSA is shut down, then run this script again.
	pause
	exit /b 1
)

echo Extraction completed in "%DEST%".
set "RUN_BAT=%DEST%\%RUN_REL:/=\%"
if not exist "%RUN_BAT%" (
	echo Run.bat not found: "%RUN_BAT%"
	pause
	exit /b 1
)

del /q "%ZIP_PATH%" >nul 2>&1

echo The existing WSA installation will be updated without uninstalling it.
echo Do not uninstall WSA if you want to keep its data.
call "%RUN_BAT%"
if errorlevel 1 (
	echo Run.bat failed.
	pause
	exit /b 1
)

endlocal
