@echo off
setlocal
rem God of War two-player: starts PCSX2 with the game (unless it is already running) and the watcher.
set "PCSX2=C:\Program Files\PCSX2\pcsx2-qt.exe"
set "ISO=C:\Users\mwml3\Downloads\God of War 1 Arabic\God of War 1 Arabic.iso"
set "PYTHON=C:\Users\mwml3\AppData\Local\Python\pythoncore-3.15-64\python.exe"
tasklist /FI "IMAGENAME eq pcsx2-qt.exe" | find /I "pcsx2-qt.exe" >nul
if errorlevel 1 start "PCSX2" "%PCSX2%" -fastboot -- "%ISO%"
echo.
echo  God of War - two players (mod version 1.0.0)
echo  Load your game from the MEMORY CARD. Player 2 appears a few seconds after you control Kratos.
echo  Leave this window open while you play. Close it to stop the mod.
echo.
start "GoW Online Rooms" "%PYTHON%" "%~dp0mod\pipeline\online_overlay.py"
"%PYTHON%" "%~dp0mod\pipeline\coop.py"
pause
endlocal
