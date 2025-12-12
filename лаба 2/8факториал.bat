@echo off
setlocal enabledelayedexpansion

if "%1"=="" (
    echo Error: Please specify a number
    echo Usage: factorial.bat [number]
    pause
    exit /b
)

set /a num=%1

if %num% lss 0 (
    echo Error: Factorial is not defined for negative numbers
    pause
    exit /b
)


if %num% gtr 20 (
    echo Error: Number is too large (max 20)
    echo Reason: 21! exceeds 64-bit integer limit
    pause
    exit /b
)

set /a result=1


if %num% equ 0 (
    set /a result=1
    goto output
)


set /a i=1
:factorial_loop
set /a result=!result!*!i!

set /a i=!i!+1

if !i! leq %num% goto factorial_loop


:output
echo Factorial of %num% is: !result!
REM Выводим результат

echo.
echo To verify using calculator:
echo 1. Open Windows Calculator
echo 2. Switch to Scientific mode
echo 3. Calculate %num%!
pause