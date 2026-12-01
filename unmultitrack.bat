@echo off
setlocal

if "%~1"=="" (
    echo Usage: unmultitrack ^<video_file^> [options]
    echo Example: unmultitrack C:\videos\recording.mp4
    echo.
    echo Options:
    echo   --video-only    Do not copy audio into each extracted file
    echo   --overwrite     Overwrite existing extracted files
    echo   --allow-single  Allow a file with only one video stream
    echo   -o ^<folder^>     Folder for the extracted files
    echo   --dry-run       Print the ffmpeg commands without running them
    exit /b 1
)

if not defined EXEDIR set "EXEDIR=%~dp0"

python "%~dp0unmultitrack.py" %*
