@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

set "PINNED_COUNT=3"

set "AUDIO_EXTS=*.wav *.mp3 *.ogg *.flac *.m4a *.aac *.wma *.alac *.aiff"
set "VIDEO_EXTS=*.mp4 *.webm *.mkv *.mov *.avi *.wmv *.m4v *.3gp *.mpeg *.mpg"

set "out=Setlist.json"
echo {> "%out%"

echo   "tracks": [>> "%out%"
set "first=1"
for %%F in (%AUDIO_EXTS% %VIDEO_EXTS%) do (
    if "!first!"=="0" echo     ,>> "%out%"
    set "first=0"

    set "mtype=audio"
    for %%E in (.mp4 .webm .mkv .mov .avi .wmv .m4v .3gp .mpeg .mpg) do (
        if /I "%%~xF"=="%%E" set "mtype=video"
    )

    set "cov="
    for %%I in (.jpg .jpeg .png .webp .jfif) do (
        if not defined cov if exist "%%~nF%%I" set "cov=%%~nF%%I"
    )

    set "T_TITLE=%%~nF"
    set "T_TITLE=!T_TITLE:"=\"!"
    set "T_FILE=%%~nxF"
    set "T_FILE=!T_FILE:"=\"!"
    set "T_COV=!cov:"=\"!"

    echo     {>> "%out%"
    echo       "title": "!T_TITLE!",>> "%out%"
    echo       "file": "!T_FILE!",>> "%out%"
    echo       "type": "!mtype!",>> "%out%"
    echo       "cover": "!T_COV!">> "%out%"
    echo     }>> "%out%"
)
echo   ],>> "%out%"

echo   "txts": [>> "%out%"
set "first=1"
for %%T in (*.txt) do (
    if "!first!"=="0" echo     ,>> "%out%"
    set "first=0"
    set "X_TITLE=%%~nT"
    set "X_TITLE=!X_TITLE:"=\"!"
    set "X_FILE=%%~nxT"
    set "X_FILE=!X_FILE:"=\"!"
    echo     {>> "%out%"
    echo       "title": "!X_TITLE!",>> "%out%"
    echo       "file": "!X_FILE!">> "%out%"
    echo     }>> "%out%"
)
echo   ]>> "%out%"

echo }>> "%out%"

for /L %%I in (1,1,%PINNED_COUNT%) do (
    if not exist "Pinned %%I.json" (
        echo []> "Pinned %%I.json"
        echo Created "Pinned %%I.json"
    )
)

endlocal
