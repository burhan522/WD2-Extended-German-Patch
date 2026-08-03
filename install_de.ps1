# =====================================================================
#  WATCH_DOGS 2: Extended  -  Deutsch-Patch  (Installer)
#  Ersetzt den Deutsch-Sprach-Slot in WD2E's patch3 durch die deutsche
#  Uebersetzung. Methode: "Append & Repoint" - die grosse patch3.dat
#  wird NICHT ueberschrieben, nur die Uebersetzung wird hinten angehaengt
#  und EIN Eintrag in patch3.fat umgebogen. Voll umkehrbar (UNINSTALL).
#  Braucht kein Python - nur Windows-PowerShell.
# =====================================================================
param([string]$GameDir = "", [switch]$DryRun)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $PSCommandPath
$GER = [byte[]](0x76,0x62,0x1F,0x25,0x11,0xBC,0x99,0xBF)   # Hash BF99BC11251F6276 (Deutsch-Slot), little-endian
$ALIGN = 16

function Is-Game($d) {
  if (-not $d) { return $false }
  return (Test-Path (Join-Path $d "data_win64\patch3.fat")) -and (Test-Path (Join-Path $d "data_win64\patch3.dat"))
}

Write-Host ""
Write-Host "=== WD2 Extended - Deutsch-Patch Installer ===" -ForegroundColor Cyan
Write-Host ""

# --- Spielordner finden: Argument -> Skriptordner -> Elternordner -> Nachfrage ---
$dir = $null
foreach ($c in @($GameDir, $ScriptDir, (Split-Path -Parent $ScriptDir))) {
  if (Is-Game $c) { $dir = $c; break }
}
while (-not $dir) {
  Write-Host "Watch-Dogs-2-Hauptordner nicht automatisch gefunden."
  $inp = Read-Host "Bitte Pfad zum WD2-Ordner eingeben (enthaelt 'bin' und 'data_win64')"
  if (Is-Game $inp) { $dir = $inp } else { Write-Host "  -> Dort fehlt data_win64\patch3.fat. Nochmal versuchen." -ForegroundColor Yellow }
}
Write-Host ("Spielordner: {0}" -f $dir) -ForegroundColor Green

$fat = Join-Path $dir "data_win64\patch3.fat"
$dat = Join-Path $dir "data_win64\patch3.dat"
$loc = Join-Path $ScriptDir "main_german.loc"
if (-not (Test-Path $loc)) { throw "main_german.loc fehlt neben diesem Skript!" }

# --- patch3.fat einlesen + Deutsch-Slot-Eintrag suchen ---
$fb = [System.IO.File]::ReadAllBytes($fat)
if ([System.Text.Encoding]::ASCII.GetString($fb,0,4) -ne "5TAF") { throw "patch3.fat ist keine gueltige FAT5-Datei." }
$depCount = [BitConverter]::ToUInt32($fb, 20)
$pos = 24 + ($depCount * 32)
$entryCount = [BitConverter]::ToUInt32($fb, $pos); $pos += 4
$entriesStart = $pos
$entryOff = -1
for ($i = 0; $i -lt $entryCount; $i++) {
  $eo = $entriesStart + $i*20
  $match = $true
  for ($j = 0; $j -lt 8; $j++) { if ($fb[$eo+$j] -ne $GER[$j]) { $match = $false; break } }
  if ($match) { $entryOff = $eo; break }
}
if ($entryOff -lt 0) { throw "Deutsch-Slot nicht in patch3.fat gefunden. Ist WATCH_DOGS 2: Extended korrekt installiert?" }

# --- Plan: Uebersetzung an patch3.dat-Ende anhaengen, Eintrag umbiegen ---
$datLen  = (Get-Item $dat).Length
$pad     = ($ALIGN - ($datLen % $ALIGN)) % $ALIGN
$newOff  = [int64]$datLen + $pad
$locBytes = [System.IO.File]::ReadAllBytes($loc)
$comp    = $locBytes.Length

# FAT5 v11 Eintrag (scheme None/0, uncomp 0):
#   b = (comp & 0x3FFFFFFF) | ((offset & 3) << 30) ; c = offset >> 2 ; e = 0
$b = ([int64]($comp -band 0x3FFFFFFF)) -bor (([int64]($newOff -band 3)) -shl 30)
$c = [int64]($newOff -shr 2)
$e = [int64]0

Write-Host ("Deutsch-Datei: {0:N0} Bytes  ->  wird bei Offset {1:N0} angehaengt" -f $comp, $newOff)

if ($DryRun) {
  # In-Memory-Probe: Eintrag schreiben, zurueckrechnen, pruefen
  $sim = $fb.Clone()
  [BitConverter]::GetBytes([uint32]$b).CopyTo($sim, $entryOff+8)
  [BitConverter]::GetBytes([uint32]$c).CopyTo($sim, $entryOff+12)
  [BitConverter]::GetBytes([uint32]$e).CopyTo($sim, $entryOff+16)
  $bb = [BitConverter]::ToUInt32($sim, $entryOff+8)
  $cc = [BitConverter]::ToUInt32($sim, $entryOff+12)
  $ee = [BitConverter]::ToUInt32($sim, $entryOff+16)
  $roComp = $bb -band 0x3FFFFFFF
  $roOff  = ([int64]$cc -shl 2) -bor (($bb -shr 30) -band 3)
  $roSch  = $ee -band 3
  $ok = ($roComp -eq $comp) -and ($roOff -eq $newOff) -and ($roSch -eq 0)
  Write-Host ("DRY-RUN: Eintrag rueckgerechnet comp={0} off={1} scheme={2} | OK={3}" -f $roComp,$roOff,$roSch,$ok)
  Write-Host "DRY-RUN: nichts geschrieben."
  return
}

# --- Backup der kleinen patch3.fat (nur beim ersten Mal) ---
$bak = "$fat.bak"
if (-not (Test-Path $bak)) { Copy-Item $fat $bak; Write-Host "Backup erstellt: patch3.fat.bak" -ForegroundColor Green }

# --- Anhaengen an patch3.dat (bestehende Daten bleiben unangetastet) ---
$fs = [System.IO.File]::Open($dat, [System.IO.FileMode]::Append, [System.IO.FileAccess]::Write)
try {
  if ($pad -gt 0) { $fs.Write((New-Object byte[] $pad), 0, $pad) }
  $fs.Write($locBytes, 0, $locBytes.Length)
} finally { $fs.Close() }

# --- Eintrag in patch3.fat umbiegen + speichern ---
[BitConverter]::GetBytes([uint32]$b).CopyTo($fb, $entryOff+8)
[BitConverter]::GetBytes([uint32]$c).CopyTo($fb, $entryOff+12)
[BitConverter]::GetBytes([uint32]$e).CopyTo($fb, $entryOff+16)
[System.IO.File]::WriteAllBytes($fat, $fb)

# --- Verifikation von der Platte ---
$v = [System.IO.File]::ReadAllBytes($fat)
$vb = [BitConverter]::ToUInt32($v, $entryOff+8)
$vc = [BitConverter]::ToUInt32($v, $entryOff+12)
$voff = ([int64]$vc -shl 2) -bor (($vb -shr 30) -band 3)
$vcomp = $vb -band 0x3FFFFFFF
if (($voff -eq $newOff) -and ($vcomp -eq $comp)) {
  Write-Host ""
  Write-Host "FERTIG! Deutsch ist installiert." -ForegroundColor Green
  Write-Host "-> Starte WATCH_DOGS 2 mit Spielsprache = Deutsch." -ForegroundColor Green
  Write-Host "-> Rueckgaengig jederzeit mit UNINSTALL_Deutsch.bat" -ForegroundColor Gray
} else {
  Write-Host "WARNUNG: Verifikation fehlgeschlagen. Bitte UNINSTALL ausfuehren." -ForegroundColor Red
}
