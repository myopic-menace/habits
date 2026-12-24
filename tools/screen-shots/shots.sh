#!/usr/bin/env bash
# Draws Habits' screens to PNG files on a computer, with no phone or emulator: the app's real classes and
# resources run on Robolectric (Android's own drawing code) over sample data (see Shots.java).
#
#   tools/screen-shots/shots.sh [output folder] [only: names that contain this text]
#
# Needs Java 21, Maven, git and the toolchain from tools/toolchain.sh in $TC. The first run downloads about
# 600 MB into ~/.m2. Not part of build.sh or the release. Nothing here goes into the APK.
# Limits: no status bar or keyboard, nothing a phone's launcher does, and widgets drawn here use the app's own
# resources, which a real launcher does not (fonts in particular).
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
CHECKS=; if [ "${1:-}" = --checks ]; then CHECKS=1; shift; fi
OUT=${1:-/tmp/habits-screen-shots/out}
ONLY=${2:-}
WORK=${WORK:-/tmp/habits-screen-shots}
TC=${TC:-$HOME/tc}
M2=${M2:-$HOME/.m2/repository}
SDK=16-robolectric-13921718
ANDROID_TEST=d32bb14109c3a7dcff24166dbdbe5c13acd0825e   # android/android-test, source of androidx.test:monitor
JAR=$TC/aj/android-34/android.jar
[ -x "$TC/aapt2" ] && [ -f "$JAR" ] || { echo "Run tools/toolchain.sh first" >&2; exit 1; }
mkdir -p "$WORK" "$OUT"
q() { grep -vE 'JAVA_TOOL|_JAVA_OPTIONS|^Note|warning' || true; }
export LD_LIBRARY_PATH=$TC/bt/linux-x86/lib64

AA=$M2/org/robolectric/android-all/$SDK/android-all-$SDK.jar
[ -f "$AA" ] || mvn -q -B dependency:get -Dartifact=org.robolectric:android-all:$SDK 2>&1 | q
[ -f "$M2/org/robolectric/android-all-instrumented/$SDK-i7/android-all-instrumented-$SDK-i7.jar" ] || mvn -q -B dependency:get -Dartifact=org.robolectric:android-all-instrumented:$SDK-i7 2>&1 | q

# androidx.test:monitor from source (Google's Maven alone publishes it). Kotlin files and androidx stubs come from stubs/.
if [ ! -f "$M2/local/androidx/test/monitor/1/monitor-1.jar" ]; then
  EP=$M2/com/google/errorprone/error_prone_annotations/2.36.0/error_prone_annotations-2.36.0.jar
  [ -f "$EP" ] || mvn -q -B dependency:get -Dartifact=com.google.errorprone:error_prone_annotations:2.36.0 2>&1 | q
  AT=$WORK/android-test
  if [ "$(git -C "$AT" rev-parse HEAD 2>/dev/null || true)" != "$ANDROID_TEST" ]; then
    rm -rf "$AT"; git init -q "$AT"
    git -C "$AT" fetch -q --depth 1 https://github.com/android/android-test "$ANDROID_TEST"
    git -C "$AT" checkout -q FETCH_HEAD
  fi
  rm -rf "$WORK/monitor"; mkdir -p "$WORK/monitor"
  javac -nowarn -proc:none -cp "$AA:$EP" -d "$WORK/monitor" $(find "$HERE/stubs" -name '*.java') \
    $(find "$AT/runner/monitor/java" -name '*.java' | grep -v 'runtime/ExposedInstrumentationApi') 2>&1 | q
  (cd "$WORK/monitor" && jar cf "$WORK/monitor.jar" .)
  mvn -q -B install:install-file -Dfile="$WORK/monitor.jar" -DgroupId=local.androidx.test -DartifactId=monitor -Dversion=1 -Dpackaging=jar 2>&1 | q
fi

# The app as build.sh makes it, minus dexing and signing: resources linked into an APK, the smali classes as a
# jar, the Java classes compiled against them.
S=$WORK/stage; rm -rf "$S"; mkdir -p "$S/gen" "$S/cls" "$S/testres/com/android/tools"
D=$(dirname "$(find "$TC/d2j" -name d2j-smali.sh)")
"$TC/aapt2" compile --dir "$ROOT/app/res" -o "$S/res.zip"
"$TC/aapt2" link -I "$JAR" --manifest "$ROOT/app/AndroidManifest.xml" "$S/res.zip" --java "$S/gen" --stable-ids "$ROOT/app/stable-ids.txt" \
  --version-code 1 --version-name shots -o "$S/base.apk"
sh "$D/d2j-smali.sh" -o "$S/classes.dex" "$ROOT/smali" >/dev/null 2>&1
sh "$D/d2j-dex2jar.sh" -f -o "$S/old.jar" "$S/classes.dex" >/dev/null 2>&1
javac -nowarn -source 8 -target 8 -cp "$JAR:$S/old.jar" -d "$S/cls" $(find "$ROOT/java" -name '*.java') 2>&1 | q
(cd "$S/cls" && python3 -I -m zipfile -e "$S/old.jar" "$S/all" && cp -r "$S/cls/." "$S/all/" && cd "$S/all" && jar cf "$S/app.jar" .)
printf 'android_merged_manifest=%s\nandroid_resource_apk=%s\nandroid_custom_package=app.personal.habits\n' "$ROOT/app/AndroidManifest.xml" "$S/base.apk" > "$S/testres/com/android/tools/test_config.properties"

if [ -n "$CHECKS" ]; then   # checks.sh: measure and try things instead of drawing them
  # The phone checks each class before running it and stops at the first bad one. The test runner doesn't, so do it here.
  mkdir -p "$S/verify"; javac -nowarn -d "$S/verify" "$HERE/Verify.java" 2>&1 | q
  java -XX:+UnlockDiagnosticVMOptions -XX:+BytecodeVerificationRemote -cp "$S/verify" Verify "$S/app.jar" "$AA" 2> >(q >&2)
  LOG=$WORK/checks.log
  ok=1; (cd "$HERE" && mvn -B -Dstage="$S" -Dforks="${FORKS:-$(nproc)}" -Dtest="${RUN:-Looks*,Rules}" -Dchecks.pics="${PICS:-}" -Dsurefire.failIfNoSpecifiedTests=false test) > "$LOG" 2>&1 || ok=
  grep -E '^(LOOK|RULE) ' "$LOG" | sort -u || true
  grep -E 'Tests run:|ERROR.*\.java|COMPILATION' "$LOG" | sort -u | head -40 || true
  [ -n "$ok" ] || { echo "✗ the checks found something, full log: $LOG" >&2; exit 1; }
  echo "✓ checks passed"; exit 0
fi

rm -f "$OUT"/*.png
LOG=$WORK/maven.log
if ! (cd "$HERE" && mvn -B -Dstage="$S" -Dshots.out="$OUT" -Dshots.only="$ONLY" test) > "$LOG" 2>&1; then
  grep -vE 'JAVA_TOOL|_JAVA_OPTIONS' "$LOG" | grep -E 'ERROR|Exception|Caused by|\tat app\.' | head -40 >&2
  echo "✗ screen pictures failed, full log: $LOG" >&2; exit 1
fi
grep -E '^SHOT' "$LOG" || true
echo "✓ $(ls "$OUT"/*.png | wc -l) pictures in $OUT"
