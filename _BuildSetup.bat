@echo off
rem Builds the program (32-bit, Release) and the setup.
rem   _BuildSetup.bat           program + setup
rem   _BuildSetup.bat nobuild   setup only (program already built)
rem   _BuildSetup.bat nosetup   program only (no setup)
rem   ... nowait                close at once (no countdown, for scripts)
rem The program is built into EXE\Win32 (ClearIconCache.exe); the setup goes
rem to Setup\Output\ClearIconCache_Setup_<version>.exe.
rem At the end a countdown closes the window; press any key to keep it open.
setlocal
set ISCC=C:\Program Files (x86)\Inno Setup 6\ISCC.exe
set BDS=C:\Program Files (x86)\Embarcadero\RAD Studio\10.0
set "NOBUILD="
set "NOSETUP="
set "NOWAIT="
for %%A in (%*) do (
  if /i "%%~A"=="nobuild" set "NOBUILD=1"
  if /i "%%~A"=="nosetup" set "NOSETUP=1"
  if /i "%%~A"=="nowait" set "NOWAIT=1"
)
cd /d "%~dp0"

if defined NOBUILD goto :setup

rem ---------------------------------------------------------------------------
rem the program
rem ---------------------------------------------------------------------------
rem only the copy started from this folder, never the installed program
powershell -NoProfile -Command "Get-Process ClearIconCache -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq '%~dp0EXE\Win32\ClearIconCache.exe' } | Stop-Process -Force"
call "%BDS%\bin\rsvars.bat"
if not exist "EXE\Win32" mkdir "EXE\Win32"
if not exist "DCU\Win32" mkdir "DCU\Win32"
msbuild ClearIconCache.dproj /t:Build /p:Config=Release /p:Platform=Win32 /p:DCC_BuildAllUnits=true /nologo /v:minimal || goto :error
echo Built EXE\Win32\ClearIconCache.exe
if defined NOSETUP (
  set "EXIT_CODE=0"
  goto :finish
)

:setup
cd /d "%~dp0Setup"
echo.
echo Building Setup...
echo.
"%ISCC%" /Q ClearIconCache.iss || goto :error
echo Built the setup:
echo.
dir /b /o-d Output\*.exe
echo.
set "EXIT_CODE=0"
goto :finish

:error
echo SETUP BUILD FAILED
set "EXIT_CODE=1"

:finish
if not defined NOWAIT call :countdown 5
exit /b %EXIT_CODE%

rem ---------------------------------------------------------------------------
rem countdown in seconds; a key press stops it and keeps the window open
rem ---------------------------------------------------------------------------
:countdown
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=%~1; try { while ($s -gt 0) { Write-Host -NoNewline ('Closing in ' + $s + ' s - press any key to keep this window open...   ' + [char]13); $end = (Get-Date).AddSeconds(1); while ((Get-Date) -lt $end) { if ([Console]::KeyAvailable) { [void][Console]::ReadKey($true); Write-Host ''; exit 1 }; Start-Sleep -Milliseconds 50 }; $s-- }; Write-Host '' } catch { }; exit 0"
if errorlevel 1 (
  echo.
  echo Press any key to close . . .
  pause >nul
)
goto :eof
