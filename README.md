# WATCH_DOGS 2: Extended — German Language Patch 🇩🇪

A community **German translation** for the **[WD2 Extended (WD2E)](https://www.nexusmods.com/watchdogs2)** mod (version **2.5.0.0**) for *Watch Dogs 2*.

WD2 Extended internally replaces **all** in‑game languages with English, so the whole UI is English while the mod is active — no matter what language you pick. This patch puts the German text back **on top of the mod**, so menus, subtitles, item / weapon / vehicle names, missions **and** the new WD2E menus all show up in German again.

- **48,138** base strings = the **real Ubisoft German localization** (extracted from your game)
- **2,270** new WD2E strings = **translated** (mod menu, body‑swap, photo mode, item names, tutorials, …)
- **Voice / audio is untouched** — only the text is swapped.

> A few symbols WD2's German character set doesn't contain are substituted (e.g. `(R)` for `®`, `-` for bullet points). Purely cosmetic.

---

## ✅ Requirements

1. *Watch Dogs 2* with **WD2 Extended 2.5.0.0** installed (i.e. `data_win64\patch3.dat` + `patch3.fat` are the WD2E files).
2. In‑game **language set to German**.
3. Windows. (The automatic installer uses PowerShell, which is built into Windows. The **manual** method needs no scripts at all.)

**Always close the game completely before installing.**

---

## 📥 Installation

You have two options — pick whichever you trust.

### Method 1 — Automatic (PowerShell script)

1. Download this repo (green **Code → Download ZIP**) and unzip it.
2. Double‑click **`INSTALL_Deutsch.bat`**
   *(or drag your `Watch Dogs 2` game folder onto it).*
3. If it can't find the game folder automatically, paste the path to your `Watch Dogs 2` folder (the one containing `bin` and `data_win64`).
4. Wait for **"FERTIG!"**, start the game — done.

> Windows SmartScreen may warn about the `.bat`/`.ps1`. Click **More info → Run anyway**. Both scripts are plain, readable text — open `install_de.ps1` in Notepad to inspect exactly what it does.

To undo: double‑click **`UNINSTALL_Deutsch.bat`**.

### Method 2 — Manual (no scripts) 🔧

Prefer not to run a stranger's script? Do it by hand. This uses only the built‑in `copy` command plus one small file swap.

> **This manual path assumes a clean WD2E 2.5.0.0 install** — i.e. your `patch3.dat` is exactly **1,145,003,840 bytes** and hasn't been appended to before. If you already used the script method, run the uninstaller (or reinstall WD2E) first.

1. **Close Watch Dogs 2.**
2. Open your game's `...\Watch Dogs 2\data_win64\` folder.
3. **Back up** `patch3.fat` — copy it and rename the copy to `patch3.fat.backup` (it's tiny, ~41 KB).
4. Copy **`main_german.loc`** (from this download) into that same `data_win64\` folder.
5. In the folder's address bar, type `cmd` and press **Enter** (opens a Command Prompt in this folder).
6. Append the German text to the archive — run:
   ```bat
   copy /b patch3.dat + main_german.loc patch3.dat
   ```
   `patch3.dat` should now be **1,148,037,620 bytes**.
7. Replace the index: **delete** `patch3.fat`, then copy the provided **`patch3_german.fat`** into `data_win64\` and **rename it to `patch3.fat`**.
8. (Optional) delete the `main_german.loc` you copied in — it's now baked into `patch3.dat`.
9. Start the game with language = German. 🎉

**Manual uninstall:** delete `patch3.fat`, rename your `patch3.fat.backup` back to `patch3.fat`. (The extra bytes appended to `patch3.dat` are harmless dead space and can stay.)

---

## 🔍 How it works (and why it's safe)

The huge `patch3.dat` (~1.1 GB) is **never overwritten**. The German text file (`main_german.loc`, ~3 MB) is only **appended to the end**, and **one entry** in the tiny `patch3.fat` index is **repointed** to it — the "**Append & Repoint**" method. `patch3.fat` is backed up first, so uninstalling is just restoring that 41 KB backup.

WD2 stores each language as one binary `.loc` string file inside the archive, addressed by a hash. WD2E fills the **German** slot (hash `BF99BC11251F6276`) with English; this patch replaces that one slot's contents with a properly‑built German `.loc` (correct sorted table structure, German Huffman tree, umlauts intact).

---

## 📦 What's in this repo

| File | Purpose |
|------|---------|
| `INSTALL_Deutsch.bat` / `UNINSTALL_Deutsch.bat` | one‑click (double‑click or drag‑and‑drop) |
| `install_de.ps1` / `uninstall_de.ps1` | the actual PowerShell scripts (open them to inspect) |
| `main_german.loc` | the German translation itself (~3 MB) |
| `patch3_german.fat` | pre‑built index for the **manual** method (clean WD2E 2.5.0.0) |
| `LIESMICH.txt` / `README_EN.txt` | offline instructions (DE / EN) |

---

## ⚠️ Notes & limitations

- Built specifically for **WD2E 2.5.0.0**. Other WD2E versions may show some new mod strings differently or blank.
- Reinstalling / updating WD2E overwrites `patch3` → just run the patch again.
- EAC: `patch3` is already modified by WD2E, so this changes nothing fundamental there.

---

## 🙏 Credits & disclaimer

- **WATCH_DOGS 2: Extended** mod — **HeySlickThatsMe**
- Original German game text — **© Ubisoft** (extracted from the game you own)
- German translation of WD2E's extra strings + patcher — **community**

You need a **legal copy of Watch Dogs 2** and the **WD2E mod**. This is an unofficial fan patch, provided as‑is, with **no warranty** — but it's fully reversible thanks to the backup / uninstaller. Not affiliated with or endorsed by Ubisoft or the WD2E author.
