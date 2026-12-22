@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "SOURCE_IMG=image.jpg"

if not exist "%SOURCE_IMG%" (
    echo Error: "%SOURCE_IMG%" not found in this folder!
    pause
    exit /b
)

echo Creating JPG copies for all tracks, RARs, and TXTs...
echo.

for %%F in (*.wav *.mp3 *.ogg *.flac *.m4a *.mp4 *.webm *.mkv *.mov *.rar *.txt) do (
    set "BASE_NAME=%%~nF"
    set "TARGET_JPG=!BASE_NAME!.jpg"

    if not exist "!TARGET_JPG!" (
        copy /Y "%SOURCE_IMG%" "!TARGET_JPG!" >nul
        echo Created: "!TARGET_JPG!"
    )
)

endlocal
