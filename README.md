# Habits

Ev's personal habit tracker and wellness app (package `app.personal.habits`), Streaks-style: habit types (check-ins, amounts, timers, avoid-habits), recurring to-dos with side quests and no-due-date repeatables, a dice roll that picks a random task, home-screen widgets, gratitude and wind-down journals, mood tracking, breathing exercises (breaths-per-minute styles plus Custom, vibration styles), a Focus/Pomodoro timer, backup/restore and an Obsidian journal export.

**Latest release: 6.1 (versionCode 25)**, the Frostline look, in `releases/Habits-6.1.apk`. This is its complete source.

## Layout (source recovered from the 5.2.2 APK, Nov 2026)

The original Java was lost in a sandbox reset, so 5.3 was rebuilt from the installed app:

- `app/res`, `app/AndroidManifest.xml`, `app/stable-ids.txt`: resources, linked with `aapt2 link --stable-ids` so IDs match the old bytecode.
- `smali/`: every class except the rewritten ones, assembled with d2j-smali into `classes.dex`.
- `java/`: classes rewritten in Java (Breathe, BreathPlan), dexed into `classes2.dex`. To change another class, rewrite it in `java/` and delete its smali files (`app-u002fpersonal-u002fhabits-u002fFoo$1.smali` and so on).
- `decompiled/`: jadx Java, for reading only (some methods fail to decompile).
- `test/`: JVM tests run by the build.

Notes: [`docs/habits-notes.md`](docs/habits-notes.md).

## Build

`VC=23 VN=5.3.1 ./build.sh`, with `TC` pointing to the toolchain (aapt2, android-34 android.jar, dx/zipalign, dex2jar 2.4.27 from ThexXTURBOXx, compiled apksig + `tools/Sign.java` compiled into `$TC/tools`) and `KEY`/`PASS` for the keystore (alias `habits`). If the key ever changes: Settings, Save a backup, uninstall, install, Restore, then re-add widgets and re-link the backup and Obsidian folders.

## Signing key

Not in this repository, on purpose. Every release must be signed with the same key to install over the previous one and keep data. Builds, by a person or an assistant, must use only the saved key below; never create a new one. If it can't be found, stop and ask. `signing-cert.sha256` pins its certificate and the build and release workflow refuse anything else. The key and its password are kept in the Apps project files on claude.ai (knowledge/claude/: `habits-signing-key.md`). Build scripts read the password from a file or `KEY_PASS`; none is stored here.

## Building

Gradle-free, no Android SDK. Set up the toolchain described in [`docs/android-build-toolchain.md`](docs/android-build-toolchain.md) (dx, zipalign, android.jar, aapt2, apksig, all from GitHub/PyPI), restore the key, then run the build script as shown above. Conventions shared by all of Ev's apps (target device, versioning, look) are in [`docs/app-conventions.md`](docs/app-conventions.md); the default palette is in [`docs/noctilucent-zen-palette.md`](docs/noctilucent-zen-palette.md).

Target: Pixel 10 on GrapheneOS, sideloaded APK.

## Releasing (Obtainium)

Installs and updates come from this repo's GitHub Releases, which Obtainium watches (add the app in Obtainium with this repo's URL).

1. Bump the version in `AndroidManifest.xml` (`versionCode` must go up).
2. Build and sign with the same key as every earlier release (see Signing key). A different key can't install over the old app.
3. Commit the APK as `releases/Habits-<version>.apk`, with optional notes in `releases/notes-<version>.md`, along with the source changes. Move the previous APK to `archive/` or delete it.
4. Push to `main`. `.github/workflows/release.yml` creates release `v<version>` with the APK attached, and Obtainium offers the update.
