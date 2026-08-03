╔═══════════════════════════════════════════════════════════════════════╗
║        WATCH_DOGS 2: EXTENDED  -  GERMAN LANGUAGE PATCH (Community)     ║
║        German translation for the "WD2 Extended" 2.5.0.0 mod            ║
╚═══════════════════════════════════════════════════════════════════════╝

WD2 Extended (WD2E) internally replaces ALL languages with English, so the
menu is always English with the mod - no matter your language setting. This
patch puts the German text file back on top of the mod: the whole game
(menus, subtitles, item/weapon/vehicle names, missions) AND the new WD2E
menu entries appear in German.

  - 48,138 original strings = the real Ubisoft German translation (from game)
  - 2,270 new WD2E strings  = translated (mod menu, photo mode, etc.)
  - Voice/audio is untouched.


REQUIREMENTS
  1. Watch Dogs 2 with the "WD2 Extended 2.5.0.0" mod installed
     (i.e. data_win64\patch3.dat + patch3.fat are the WD2E files)
  2. Game language set to German
  3. Windows with PowerShell (built in - NO Python needed)


INSTALL  (close Watch Dogs 2 first!)
  Option A - double-click INSTALL_Deutsch.bat, and if the game folder isn't
             found automatically, type the path to your Watch Dogs 2 folder
             (the one containing "bin" and "data_win64").
  Option B - drag your Watch Dogs 2 folder onto INSTALL_Deutsch.bat.
  (SmartScreen warning? "More info" -> "Run anyway". The script is plain
   text - see install_de.ps1.)


UNINSTALL (back to English)
  Double-click UNINSTALL_Deutsch.bat (close the game first).


HOW IT WORKS (fully reversible & safe)
  The huge patch3.dat (~1.1 GB) is NOT overwritten. The German text file
  (main_german.loc, ~3 MB) is only appended to the end, and ONE entry in the
  tiny patch3.fat is repointed to it ("Append & Repoint"). patch3.fat is
  backed up to patch3.fat.bak first; UNINSTALL just restores that backup.


NOTES
  - Built for WD2 Extended 2.5.0.0. Other WD2E versions may show some new mod
    strings differently or blank.
  - A few symbols WD2's German charset lacks are substituted (e.g. (R) for ®).
    Purely cosmetic.
  - Re-installing/updating WD2E overwrites patch3 - just run the patch again.


CREDITS
  - "WATCH_DOGS 2: Extended" mod: HeySlickThatsMe
  - Original German game text: (c) Ubisoft (extracted from the game)
  - German translation of WD2E's extra strings + patcher: Community
  You need a legal copy of Watch Dogs 2 + the WD2E mod. No warranty; use at
  your own risk (but fully reversible thanks to the backup/UNINSTALL).
