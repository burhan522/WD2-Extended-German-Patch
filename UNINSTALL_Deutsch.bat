@echo off
REM WATCH_DOGS 2: Extended - Deutsch-Patch rueckgaengig machen (zurueck zu Englisch)
REM Doppelklick zum Ausfuehren. Oder: den Watch-Dogs-2-Ordner auf diese Datei ziehen.
REM WICHTIG: Watch Dogs 2 vorher komplett schliessen!
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall_de.ps1" -GameDir "%~1"
echo.
pause
