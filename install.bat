@echo off
setlocal
rem ============================================================
rem  War in the North - Widescreen Mod
rem  Author:  Imyala
rem  Version: 1.9.5
rem  Home:    https://github.com/Imyala/LOTR-WITN-Legacy-Mod-Widescreen-Splitscreen
rem  Licensed under MIT. Copyright (c) 2026 Imyala.
rem  Keep this header intact in forks and redistributions.
rem ============================================================
rem  1.9.5: written WITHOUT goto labels and WITHOUT ( ) blocks on purpose.
rem  A batch file that reaches a PC with Unix line endings (for example from
rem  GitHub's "Download ZIP" of the source) can fail to find its labels and
rem  close at once.  Straight-line "if" tests work with either line ending,
rem  and every way out of this file ends at the same "pause".
cd /d "%~dp0"
title War in the North - Widescreen Mod 1.9.5

echo.
echo   War in the North - Widescreen Mod 1.9.5 - by Imyala
echo   widescreen + HUD, local split screen

set WITN_ERR=
set PY=
if not exist witn.exe set WITN_ERR=nogame
if not defined WITN_ERR if not exist witn_patch.py set WITN_ERR=nofiles
if not defined WITN_ERR if not exist witn_hud_shift.py set WITN_ERR=nofiles

rem --- find a Python 3 that actually runs.  "where python" is not enough: on
rem     a fresh Windows it finds the Microsoft Store placeholder, which is not
rem     Python at all.  Each candidate is asked to start and say it is 3.x.
if not defined WITN_ERR py -3 -c "import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)" >nul 2>&1 && set PY=py -3
if not defined WITN_ERR if not defined PY python -c "import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)" >nul 2>&1 && set PY=python
if not defined WITN_ERR if not defined PY python3 -c "import sys; sys.exit(0 if sys.version_info[0] == 3 else 1)" >nul 2>&1 && set PY=python3
if not defined WITN_ERR if not defined PY set WITN_ERR=nopython

rem --- everything else is done by the patcher itself: it looks at the monitor,
rem     asks for the resolution, patches witn.exe and repositions the HUD.
if not defined WITN_ERR %PY% witn_patch.py --setup
if not defined WITN_ERR if errorlevel 1 set WITN_ERR=failed

if "%WITN_ERR%"=="nogame" echo.
if "%WITN_ERR%"=="nogame" echo   witn.exe is not in this folder.
if "%WITN_ERR%"=="nogame" echo   Copy every file from this package into your game folder, the one
if "%WITN_ERR%"=="nogame" echo   that contains witn.exe, then run install.bat from there:
if "%WITN_ERR%"=="nogame" echo       ...\steamapps\common\LORWIN
if "%WITN_ERR%"=="nogame" echo   If you double-clicked install.bat inside the zip: extract the zip first.

if "%WITN_ERR%"=="nofiles" echo.
if "%WITN_ERR%"=="nofiles" echo   Some of the mod's files are missing from this folder.
if "%WITN_ERR%"=="nofiles" echo   Copy EVERY file from the package into the game folder, the one that
if "%WITN_ERR%"=="nofiles" echo   contains witn.exe - install.bat on its own is not enough.

if "%WITN_ERR%"=="nopython" echo.
if "%WITN_ERR%"=="nopython" echo   Python 3 was not found, or the "python" on this PC is only the
if "%WITN_ERR%"=="nopython" echo   Microsoft Store placeholder.
if "%WITN_ERR%"=="nopython" echo   Install it from https://www.python.org/downloads/ and tick
if "%WITN_ERR%"=="nopython" echo   "Add python.exe to PATH" on the first page of the installer,
if "%WITN_ERR%"=="nopython" echo   then close this window and run this again.

if "%WITN_ERR%"=="failed" echo.
if "%WITN_ERR%"=="failed" echo   Something went wrong - the message above says what.  Nothing was left
if "%WITN_ERR%"=="failed" echo   half-applied: both scripts always rebuild from their .original backup.
if "%WITN_ERR%"=="failed" echo   If you ask for help, copy this whole window - the first lines say
if "%WITN_ERR%"=="failed" echo   which version of the mod and which game build this is.

echo.
pause
if defined WITN_ERR exit /b 1
exit /b 0
