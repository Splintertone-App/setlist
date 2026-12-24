@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

:: Supported Windows 10 image extensions
set "IMG_EXTS=.jpg .jpeg .png .webp .bmp .gif .tif .tiff .jfif .ico"

set "out=Setlist.json"
echo {> "%out%"
echo   "albums": [>> "%out%"

set "first=1"
for /D %%D in (*) do (
    set "ALBUM=%%~nxD"
    if /I not "!ALBUM!"=="_temp_rar" (
        if "!first!"=="0" echo     ,>> "%out%"
        set "first=0"

        :: Find cover inside the album folder matching the album folder name
        set "ALBUM_COV="
        for %%I in (%IMG_EXTS%) do (
            if not defined ALBUM_COV (
                if exist "!ALBUM!\!ALBUM!%%I" (
                    set "ALBUM_COV=!ALBUM!/!ALBUM!%%I"
                )
            )
        )

        set "A_NAME=!ALBUM:"=\"!"
        set "A_COV=!ALBUM_COV:"=\"!"

        echo     {>> "%out%"
        echo       "name": "!A_NAME!",>> "%out%"
        echo       "folder": "!A_NAME!",>> "%out%"
        echo       "cover": "!A_COV!">> "%out%"
        echo     }>> "%out%"
    )
)

echo   ]>> "%out%"
echo }>> "%out%"
echo Done! Registered albums in Setlist\Setlist.json.
endlocal
