@echo off
setlocal enabledelayedexpansion

set "SOURCE_IMG=image_81861b2c.jpg"

if not exist "%SOURCE_IMG%" (
    echo Error: "%SOURCE_IMG%" not found in this folder!
    pause
    exit /b
)

set "WINRAR="
if exist "%ProgramFiles%\WinRAR\WinRAR.exe" set "WINRAR=%ProgramFiles%\WinRAR\WinRAR.exe"
if exist "%ProgramFiles(x86)%\WinRAR\WinRAR.exe" set "WINRAR=%ProgramFiles(x86)%\WinRAR\WinRAR.exe"

if "%WINRAR%"=="" (
    echo Error: WinRAR not found!
    pause
    exit /b
)

echo Rebuilding RAR archives cleanly with the new JPG cover...
echo.

for %%F in (*.rar) do (
    set "BASE_NAME=%%~nF"
    set "TARGET_JPG=!BASE_NAME!.jpg"

    echo Processing: !BASE_NAME!

    :: 1. Copy image_81861b2c.jpg to "Track Name.jpg" in the main folder
    copy /Y "%SOURCE_IMG%" "!TARGET_JPG!" >nul

    :: 2. Extract the RAR to a clean temporary folder
    mkdir "_temp_rar" 2>nul
    "%WINRAR%" x -ibck -o+ "%%F" "_temp_rar\" >nul

    :: 3. Delete all old .jpg files inside the extracted folders
    del /S /Q "_temp_rar\*.jpg" >nul 2>&1

    :: 4. Copy the new .jpg into the extracted subfolder
    for /D %%D in ("_temp_rar\*") do (
        copy /Y "!TARGET_JPG!" "%%D\!TARGET_JPG!" >nul
    )

    :: 5. Delete the old messy .rar and pack a clean one with just the single folder
    del /Q "%%F"
    "%WINRAR%" a -ibck -ep1 -r "%%F" "_temp_rar\*" >nul

    :: 6. Clean up the temporary folder
    rmdir /S /Q "_temp_rar"
)

endlocal