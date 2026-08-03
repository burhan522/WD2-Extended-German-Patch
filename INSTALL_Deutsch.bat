@echo off
REM WATCH_DOGS 2: Extended - Deutsch-Patch installieren
REM Doppelklick zum Ausfuehren. Oder: den Watch-Dogs-2-Ordner auf diese Datei ziehen.
REM WICHTIG: Watch Dogs 2 vorher komplett schliessen!
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_de.ps1" -GameDir "%~1"
echo.
pause
