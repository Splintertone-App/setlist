@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "WINRAR="
if exist "%ProgramFiles%\WinRAR\WinRAR.exe" set "WINRAR=%ProgramFiles%\WinRAR\WinRAR.exe"
if exist "%ProgramFiles(x86)%\WinRAR\WinRAR.exe" set "WINRAR=%ProgramFiles(x86)%\WinRAR\WinRAR.exe"

if "%WINRAR%"=="" (
    echo Error: WinRAR not found! Please install WinRAR or check its installation path.
    pause
    exit /b
)

echo Creating RAR archives with internal subfolders...
echo.

for %%F in (*.wav *.mp3 *.ogg *.flac *.m4a *.mp4 *.webm *.mkv *.mov) do (
    set "BASE_NAME=%%~nF"
    set "RAR_FILE=!BASE_NAME!.rar"

    if not exist "!RAR_FILE!" (
        echo Packing: !BASE_NAME!

        :: 1. Create a temporary folder matching the track name
        if exist "!BASE_NAME!" rmdir /S /Q "!BASE_NAME!"
        mkdir "!BASE_NAME!"

        :: 2. Copy all matching media, image, and txt files into that folder
        for %%E in (.wav .mp3 .ogg .flac .m4a .mp4 .webm .mkv .mov .jpg .jpeg .png .webp .txt) do (
            if exist "!BASE_NAME!%%E" (
                copy /Y "!BASE_NAME!%%E" "!BASE_NAME!\!BASE_NAME!%%E" >nul
            )
        )

        :: 3. Pack the folder into Track Name.rar
        "%WINRAR%" a -ibck -r "!RAR_FILE!" "!BASE_NAME!" >nul

        :: 4. Delete the temporary folder
        rmdir /S /Q "!BASE_NAME!"

        echo   - Created "!RAR_FILE!"
    ) else (
        echo Skipping "!RAR_FILE!" - already exists.
    )
)

endlocal