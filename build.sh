#!/bin/bash
# Habits 5.3+ build (source recovered from the 5.2.2 APK after the original source was lost).
#  - app/res + app/AndroidManifest.xml: resources, linked with --stable-ids so resource IDs match the old code.
#  - smali/: every class except the ones rewritten in java/ (assembled with d2j-smali into classes.dex).
#  - java/: classes rewritten as Java (Breathe, BreathPlan), compiled and dexed into classes2.dex.
#    To change another class: write it in java/, delete its smali files (name-u002f... incl. $inner ones).
#  - decompiled/: jadx output for reading only (not compiled).
# Needs TC with: aapt2, aj/android-34/android.jar, bt (dx.jar, zipalign, libc++), d2j, apksig-out, tools/Sign.class (compile tools/Sign.java against apksig-out).
# Key: KEY=habits.p12 PASS=... (alias habits). Toolchain: TC=... tools/toolchain.sh. Usage: ./build.sh (or VC=.. VN=.. ./build.sh)
set -e
TC=${TC:-$HOME/tc}
VC=${VC:-26}; VN=${VN:-6.2}   # current release; bump both for the next one
cd "$(dirname "$0")"
export LD_LIBRARY_PATH=$TC/bt/linux-x86/lib64
D=$(dirname $(find $TC/d2j -name d2j-smali.sh))
JAR=$TC/aj/android-34/android.jar
rm -rf build && mkdir -p build/gen build/cls build/old build/out
$TC/aapt2 compile --dir app/res -o build/res.zip
$TC/aapt2 link -I $JAR --manifest app/AndroidManifest.xml build/res.zip --java build/gen --stable-ids app/stable-ids.txt \
  --version-code $VC --version-name $VN -o build/base.apk
sh $D/d2j-smali.sh -o build/classes.dex smali >/dev/null 2>&1
sh $D/d2j-dex2jar.sh -f -o build/old.jar build/classes.dex >/dev/null 2>&1
javac -nowarn -source 8 -target 8 -cp $JAR:build/old.jar -d build/cls $(find java -name '*.java') 2>&1 | grep -v "JAVA_TOOL\|_JAVA\|warning\|^Note" || true
javac -nowarn -d build/test -cp build/cls java/BreathPlan.java test/*.java 2>&1 | grep -v "JAVA_TOOL\|_JAVA" || true
java -cp build/test app.personal.habits.T
java -cp build/test:build/cls app.personal.habits.NightArtTest
java -cp $TC/bt/common/framework/dx.jar com.android.dx.command.Main --dex --min-sdk-version=30 --output=build/classes2.dex build/cls
cp build/base.apk build/unsigned.apk && (cd build && zip -q unsigned.apk classes.dex classes2.dex)
$TC/bt/linux-x86/bin/zipalign -f -p 4 build/unsigned.apk build/aligned.apk
java -cp $TC/apksig-out:$TC/tools Sign ${KEY:-$TC/habits.p12} ${PASS:-$(cat $TC/habits-pass.txt)} habits build/aligned.apk build/out/habits-$VN.apk
java -cp $TC/apksig-out:$TC/tools Sign verify build/out/habits-$VN.apk
# Signing key guard: the APK must be signed by the key pinned in signing-cert.sha256, or it
# will not install as an update. Never make a new key to get past this; restore the existing one.
python3 -I tools/apk-cert.py "build/out/habits-$VN.apk" --expect "$(tr -d ' \n' < signing-cert.sha256)" >/dev/null || { rm -f "build/out/habits-$VN.apk"; echo "✗ Wrong signing key: restore the original key, do not create a new one." >&2; exit 1; }
echo "▸ Signer matches signing-cert.sha256"
ls -l build/out/
