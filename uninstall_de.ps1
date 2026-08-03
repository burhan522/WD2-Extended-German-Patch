# =====================================================================
#  WATCH_DOGS 2: Extended  -  Deutsch-Patch  (Deinstallieren / Rueckgaengig)
#  Stellt die original patch3.fat aus dem Backup wieder her -> zurueck zu
#  Englisch (WD2E-Standard). Die an patch3.dat angehaengten Bytes bleiben
#  als harmloser toter Ballast liegen (stoeren nicht).
# =====================================================================
param([string]$GameDir = "")

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $PSCommandPath

function Is-Game($d) {
  if (-not $d) { return $false }
  return (Test-Path (Join-Path $d "data_win64\patch3.fat"))
}

Write-Host ""
Write-Host "=== WD2 Extended - Deutsch-Patch DEINSTALLIEREN ===" -ForegroundColor Cyan
Write-Host ""

$dir = $null
foreach ($c in @($GameDir, $ScriptDir, (Split-Path -Parent $ScriptDir))) {
  if (Is-Game $c) { $dir = $c; break }
}
while (-not $dir) {
  $inp = Read-Host "Bitte Pfad zum WD2-Ordner eingeben (enthaelt 'bin' und 'data_win64')"
  if (Is-Game $inp) { $dir = $inp } else { Write-Host "  -> data_win64\patch3.fat fehlt dort. Nochmal." -ForegroundColor Yellow }
}

$fat = Join-Path $dir "data_win64\patch3.fat"
$bak = "$fat.bak"
if (-not (Test-Path $bak)) {
  Write-Host "Kein Backup (patch3.fat.bak) gefunden - nichts zu tun (evtl. war nie installiert)." -ForegroundColor Yellow
  return
}
Copy-Item $bak $fat -Force
Write-Host "FERTIG! Zurueckgesetzt auf Englisch (WD2E-Standard)." -ForegroundColor Green
Write-Host "-> Beim naechsten Start ist das Menue wieder englisch." -ForegroundColor Gray
