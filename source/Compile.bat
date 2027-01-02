@echo off
rem ================================================================
rem  The Gamers Menu, compiler. Double-click it: it builds the finished ELF.
rem  It needs Python 3 and clang + ld.lld 23.1.6 in toolchain\llvm (see README.md).
rem ================================================================
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"

rem ================================================================
rem  THE VERSION OF THE MENU. Change it here, save, compile.
rem  Letters, digits, dots, - and _. No spaces. It goes into the name of the finished file;
rem  the text inside of the menu stays as it is in the source.
rem ================================================================
set "MENU_VERSION=0.8"
rem -----------------------------------------------------------------

rem ================================================================
rem  THE FIRMWARES this build is for. One file runs on all of them:
rem  the loader finds the firmware of the console by itself.
rem ================================================================
set "FIRMWARES=13.60 14.00 14.10 14.20 14.22 14.23 14.40 14.42"
rem -----------------------------------------------------------------

title The Gamers Menu - Compiler

rem ================================================================ settings
set "TOOLS=%~dp0toolchain"
set "PY=%TOOLS%\python\python.exe"
if not exist "%PY%" for %%P in (python.exe py.exe) do if not defined PYFOUND for /f "delims=" %%X in ('where %%P 2^>nul') do if not defined PYFOUND set "PYFOUND=%%X"
if not exist "%PY%" if defined PYFOUND set "PY=!PYFOUND!"
rem the offline release build, built from this source
set "RELEASE_SHA=f809937148d72ae00fe787f9ff0de68300614e3aa33eb32543d746c8e42ffeb8"
set "FILE=LeonidaLoader_v%MENU_VERSION%.elf"
set "OUT=Compiled Outputs\PS5-13.60-to-14.42\Release"
set "ASK=1"
if /i "%~1"=="--noninteractive" set "ASK="
if not exist logs mkdir logs

rem ================================================================ colors
set "O="& set "G="& set "R="& set "D="& set "N="
if not defined NO_COLOR for /f %%E in ('echo prompt $E^| cmd') do (
    set "O=%%E[38;2;255;140;0m"
    set "G=%%E[92m"
    set "R=%%E[91m"
    set "D=%%E[90m"
    set "N=%%E[0m"
)

rem ================================================================ screen
echo.
echo  !O!======================================================================!N!
echo    !O!THE GAMERS MENU!N!   compiler, offline build
echo  !O!======================================================================!N!
echo    Menu version   %MENU_VERSION%
echo    Game           01.002.001 and 01.003.001, one file for both
echo    Firmware       %FIRMWARES%
echo.

rem ================================================================ check the tools
set "STAGE=check the tools"
set "MISSING="
if not exist "%PY%" set "MISSING=!MISSING! python"
for %%F in ("llvm\bin\clang.exe" "llvm\bin\ld.lld.exe" "ps5-payload-sdk\target\include\stdio.h") do if not exist "%TOOLS%\%%~F" set "MISSING=!MISSING! %%~F"
if defined MISSING (
    echo    !R!Missing in the folder toolchain:!N!!MISSING!
    goto failed
)

rem ================================================================ build
set "STAGE=compile and link"
echo  !D!Compiling all C files, both menus, GoodLoader and the loader...!N!
"%PY%" -E -s -B tools\build.py > logs\build.txt 2>&1
set "ENDED=!errorlevel!"
type logs\build.txt
if not "!ENDED!"=="0" goto failed

set "STAGE=copy the finished file"
if not exist "%OUT%" mkdir "%OUT%"
copy /y LeonidaLoader_v0.8.elf "%OUT%\%FILE%" >nul
if errorlevel 1 goto failed

set "SAME="
set "HASH="
for /f "skip=1 delims=" %%H in ('certutil -hashfile "%OUT%\%FILE%" SHA256') do if not defined HASH set "HASH=%%H"
set "HASH=!HASH: =!"
if /i "!HASH!"=="%RELEASE_SHA%" set "SAME=1"

echo.
echo  !O!======================================================================!N!
echo    !G!PASS!N!  Built. Not run on the console yet.
echo.
echo    File        %OUT%\%FILE%
echo    SHA-256     !HASH!
if defined SAME (echo    Compared    !G!the same as the offline release build!N!) else echo    Compared    !R!not the release build!N!: you changed something, or a tool is a different version.
echo.
echo    Next: send it to the console like any other payload, port 9021.
echo  !O!======================================================================!N!
set "CODE=0"
goto finish

:failed
echo.
echo  !O!======================================================================!N!
echo    !R!FAIL!N!  Stopped at: !STAGE!. The last good file was kept.
echo    Details: logs\build.txt
echo  !O!======================================================================!N!
set "CODE=1"

:finish
if defined ASK (
    echo.
    echo  Press any key to close this window.
    pause >nul
)
exit /b %CODE%
