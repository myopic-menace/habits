# Habits

Ev's personal habit tracker and wellness app (package `app.personal.habits`), Streaks-style: habit types (check-ins, amounts, timers, avoid-habits), recurring to-dos with side quests and no-due-date repeatables, a dice roll that picks a random task, home-screen widgets, gratitude and wind-down journals, mood tracking, breathing exercises (breaths-per-minute styles plus Custom, vibration styles), a Focus/Pomodoro timer, backup/restore and an Obsidian journal export.

**Latest release: 7.0.1 (versionCode 28)**, the Duskfall 2.1 look with Jost on widgets, built by the "Build and sign release" workflow into `releases/`. This is its complete source.

## Layout (source recovered from the 5.2.2 APK, Nov 2026)

The original Java was lost in a sandbox reset, so 5.3 was rebuilt from the installed app:

- `app/res`, `app/AndroidManifest.xml`, `app/stable-ids.txt`: resources, linked with `aapt2 link --stable-ids` so IDs match the old bytecode.
- `smali/`: every class except the rewritten ones, assembled with d2j-smali into `classes.dex`.
- `java/`: classes rewritten in Java (Breathe, BreathPlan, and the look: Dusk, Glass, U, Ring, Pal, Horizon, Hero), dexed into `classes2.dex`. To change another class, rewrite it in `java/` and delete its smali files (`app-u002fpersonal-u002fhabits-u002fFoo$1.smali` and so on).
- `decompiled/`: jadx Java of 5.2.2, for reading only (some methods fail to decompile, and it is older than `smali/`; run jadx on `build/classes.dex` for the current code).
- The look (Duskfall 2.1, since 7.0) lives in `java/Dusk.java` (colours, Jost, the card, the sky and picture, the page pass that joins list rows and sets gaps, the widget glass flag), with `Glass`, `U`, `Ring`, `Pal`, `Horizon` and `Hero` rewritten in Java on top of it. Colours written into the remaining smali were swapped in place. New resources are found by name (`getIdentifier`), because `R` comes from the old bytecode.
- Widgets: a launcher that draws the glass itself (Prism) sets the widget option `duskfall_glass`; then `Dusk.widget` removes the widget's own background. Widget words are drawn as pictures in Jost by `java/WidgetWords.java` (Android does not load an app font inside a widget): the widget layouts hold an ImageView under each old text id, and the smali `setTextViewText` and `setTextColor` calls point at `WidgetWords.text` and `WidgetWords.color`. How each id looks is in `WidgetWords.style`.
- `tools/duskfall-art/render.cjs` paints the northern lights picture (`app/res/drawable-nodpi/dusk_lights*.webp`). `tools/screen-shots/shots.sh [out] [filter]` draws every screen, dialog and widget to PNGs without a phone (Robolectric).
- Jost (`app/res/font/`) is under the SIL Open Font License: [`docs/Jost-OFL.txt`](docs/Jost-OFL.txt).
- `test/`: JVM tests run by the build.

Notes: [`docs/habits-notes.md`](docs/habits-notes.md).

## Build

`./build.sh` (version from `VC`/`VN` at its top, or override them: `VC=28 VN=7.0.1 ./build.sh`), with `TC` pointing to the toolchain (aapt2, android-34 android.jar, dx/zipalign, dex2jar 2.4.27 from ThexXTURBOXx, compiled apksig + `tools/Sign.java` compiled into `$TC/tools`) and `KEY`/`PASS` for the keystore (alias `habits`). If the key ever changes: Settings, Save a backup, uninstall, install, Restore, then re-add widgets and re-link the backup and Obsidian folders.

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

### Releasing from GitHub (no key on your computer)

GitHub can build and sign a release itself, so any assistant (Claude, ChatGPT/Codex) or a person can ship from the repository alone:

1. Bump `VC` and `VN` near the top of `build.sh`, add `releases/notes-<version>.md`, and push to `main`.
2. Run **Actions > Build and sign release > Run workflow** on `main`. It sets up the toolchain (`tools/toolchain.sh`, pinned downloads), restores the key from the repository secrets `HABITS_KEYSTORE_B64` and `HABITS_KEYSTORE_PASSWORD`, runs `build.sh` (which refuses any key but the pinned one), commits `releases/Habits-<version>.apk` in place of the previous APK, and starts the publish workflow.
3. Tick **dry run** to only build and sign, with nothing committed or published.

The secrets hold the same saved key as above. If they are missing the workflow stops; never replace them with a new key.
