@echo off
setlocal enabledelayedexpansion

if "%1"=="" goto error
if "%2"=="" goto error

echo Common files in both directories:

for %%i in ("%1\*.*") do (
   
    if exist "%2\%%~nxi" (
        echo %%~nxi
    )
)

goto end

:error
echo Error: Please specify two directories
echo Usage: common_files.bat [dir1] [dir2]

:end
echo.
pause