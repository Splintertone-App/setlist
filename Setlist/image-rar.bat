@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "SOURCE_IMG=image.jpg"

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

    copy /Y "%SOURCE_IMG%" "!TARGET_JPG!" >nul

    mkdir "_temp_rar" 2>nul
    "%WINRAR%" x -ibck -o+ "%%F" "_temp_rar\" >nul

    del /S /Q "_temp_rar\*.jpg" >nul 2>&1

    for /D %%D in ("_temp_rar\*") do (
        copy /Y "!TARGET_JPG!" "%%D\!TARGET_JPG!" >nul
    )

    del /Q "%%F"
    "%WINRAR%" a -ibck -ep1 -r "%%F" "_temp_rar\*" >nul

    rmdir /S /Q "_temp_rar"
)

endlocal
