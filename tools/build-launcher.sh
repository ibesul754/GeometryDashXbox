#!/bin/bash
# JDK 17 or 21, Android SDK platform 34 and build-tools 35.0.0.
set -eu
cd "$(dirname "$0")/.."
sdk="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
bt="${BUILD_TOOLS:-$sdk/build-tools/35.0.0}"
android="${ANDROID_JAR:-$sdk/platforms/android-34/android.jar}"
test -f "$android" && test -f "$bt/core-lambda-stubs.jar" || { echo "Android SDK not found" >&2; exit 1; }
mkdir -p build
work=$(mktemp -d "$PWD/build/launcher-XXXXXXXX")
mkdir "$work/classes" "$work/dex" "$work/test"
compile() {
    java -m jdk.compiler/com.sun.tools.javac.Main -encoding UTF-8 "$@"
}
src=launcher-src/com/basil/wariowaregold
compile -d "$work/test" "$src/LaunchChecks.java" tests/LaunchChecksTest.java
java -Djava.io.tmpdir="$work/test" -cp "$work/test" com.basil.wariowaregold.LaunchChecksTest
compile -source 8 -target 8 -Xlint:-options -bootclasspath "$android:$bt/core-lambda-stubs.jar" \
    -d "$work/classes" "$src"/*.java
"$bt/d8" --lib "$android" --min-api 26 --output "$work/dex" "$work/classes/com/basil/wariowaregold/"*.class
cp "$work/dex/classes.dex" build/classes2.dex
echo "Built build/classes2.dex"
