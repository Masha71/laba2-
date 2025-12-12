@echo off
setlocal enabledelayedexpansion

echo Enter integers one per line (enter '-' to finish):

set min=999999
set max=-999999

:input_loop
set /p num="Number: "

if "!num!"=="-" goto calculate

if "!num!"=="" goto input_loop

set /a num=!num!

if !num! lss !min! set min=!num!

if !num! gtr !max! set max=!num!

goto input_loop

:calculate
echo.
echo Minimum: !min!
echo Maximum: !max!

pause