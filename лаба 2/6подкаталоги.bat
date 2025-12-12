@echo off
setlocal enabledelayedexpansion

set count=0

for /f "delims=" %%i in ('dir "%1" /ad /s 2^>nul ^| find "Dir(s)"') do (
    
    for /f "tokens=2" %%j in ("%%i") do (
        
        set count=%%j
    )
)

echo Total subdirectories: !count!

pause