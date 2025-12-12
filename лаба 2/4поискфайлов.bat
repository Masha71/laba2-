@echo off

setlocal enabledelayedexpansion

if "%1"=="" goto no_params
if "%2"=="" goto no_params

echo Files with extension .%2 in directory %1:

for %%i in ("%1\*.%2") do (
    echo %%i
)

goto end

:no_params
echo Error: Please specify directory and extension
echo Usage: find_files.bat [directory] [extension]

:end
echo.
pause
