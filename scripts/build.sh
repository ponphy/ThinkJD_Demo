#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BIN="$ROOT/bin"
mkdir -p "$BIN"
CP="$ROOT/lib/thinkjdbc-1.4.6_17.jar:$ROOT/lib/commons-dbutils-1.7.jar:$ROOT/lib/fastjson-1.2.38.jar:$ROOT/lib/mysql-connector-j-8.0.33.jar:$ROOT/lib/junit-4.13.2.jar:$ROOT/lib/hamcrest-core-1.3.jar:$BIN"
BUILD_DIR="${TMPDIR:-/tmp}/thinkjd-demo-build"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/bin"
cp -r "$ROOT/src/com" "$BUILD_DIR/"
TEST_JAVA="$BUILD_DIR/com/llqqww/thinkjdbc/demo/ThinkJDTest.java"
UNIT_JAVA="$BUILD_DIR/com/llqqww/thinkjdbc/demo/ThinkJDUnitTest.java"
sed -i 's/throws FileNotFoundException, IOException, ClassNotFoundException, SQLException/throws Exception/' "$TEST_JAVA"
for fn in add delete save select count execute; do
  sed -i "s/public static void ${fn}(){/public static void ${fn}() throws Exception {/" "$TEST_JAVA"
done
sed -i 's/throws SQLException/throws Exception/g' "$UNIT_JAVA"
perl -i -pe 's/public void (testFindClassOfObject|testSave|testDeleteStringObject|testDelete|testStartTrans)\(\)/public void $1() throws Exception/' "$UNIT_JAVA"
JAVA8="${JAVA8_HOME:-/usr/lib/jvm/java-8-openjdk-amd64}"
JAVAC="$JAVA8/bin/javac"
JAVA="$JAVA8/bin/java"
if [[ ! -x "$JAVAC" ]]; then
  JAVAC=javac
  JAVA=java
fi
"$JAVAC" -encoding GBK -d "$BUILD_DIR/bin" -cp "$CP" "$BUILD_DIR"/com/llqqww/thinkjdbc/demo/*.java "$ROOT/scripts/SmokeTest.java"
cp -r "$BUILD_DIR/bin/"* "$BIN/"
echo "Built classes in $BIN"
