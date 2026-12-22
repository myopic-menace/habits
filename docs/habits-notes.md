# Habits notes

Supersedes the Habits row in `00-index` (that row is stale at 3.2.2).

- Latest: **5.3.1 (code 23)**, 2026-12-11: generic widget-preview and example text, otherwise 5.3.
- 5.3 was code 22, package `app.personal.habits`. Key: `habits-signing-key` (new from 5.3).
- 5.3: breathing styles set by breaths per minute (Calm 6, Box 4, 4-7-8 3, Sigh 6 by default; half-breath steps); Custom keeps seconds for in/hold/out/hold. "Which one?" guide (help icon on the breathing screen) says what each style is best for. Old per-style seconds settings convert to a rate once.
- 5.2.2: vibration picker (Count default, Three pulses, Swell, Follow the breath). 5.2: Focus/Pomodoro timer (Mind tab, exact alarms, break nudges suggest a dice-eligible task). 5.1/5.1.1: Noctilucent Glow background (ribbons eased off below the top bar for 7:1), aurora add button, dice opt-out (timed habits/tasks out by default).

## Source recovery (2026-11-24)
The sandbox reset lost the original Java source and the old key. Rebuilt from the 5.2.2 APK:
- `app/res` + manifest from jadx, linked with `aapt2 link --stable-ids` (IDs dumped from the old APK) so resource IDs match the old bytecode.
- `smali/`: baksmali (dex2jar's d2j-baksmali) of the old classes.dex; assembled back with d2j-smali into classes.dex. Re-dexing dex2jar output with dx fails ("stack: overflow"), so don't do that.
- `java/`: classes rewritten in Java (Breathe, BreathPlan). To change another class, rewrite it in java/ and delete its smali files (names like `app-u002fpersonal-u002fhabits-u002fFoo$1.smali`). Compiled against android.jar + dex2jar of the smali dex, dexed with dx into classes2.dex.
- To read a class that is still smali, run jadx on `build/classes.dex` (the old `decompiled/` copy of 5.2.2 was removed in 7.0.2).
- Ev has `Habits-5.3-source.zip` with all of this and `build.sh`. Toolchain per `android-build-toolchain` plus jadx 1.5.1 and dex2jar 2.4.27 (ThexXTURBOXx) from GitHub releases.
- Install note for any future key change: Settings → Save a backup…, uninstall, install, Restore…; re-add widgets, re-link the auto-backup and Obsidian folders.
