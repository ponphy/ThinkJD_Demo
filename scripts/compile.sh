#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
"$ROOT/scripts/download-deps.sh"
CP="$ROOT/lib/deps/thinkjdbc.jar:$ROOT/lib/deps/commons-dbutils.jar:$ROOT/lib/deps/mysql-connector.jar:$ROOT/lib/deps/junit.jar:$ROOT/lib/deps/hamcrest.jar:$ROOT/lib/fastjson-1.2.38.jar:$ROOT/lib/HikariCP-2.7.2.jar:$ROOT/lib/slf4j-api-1.7.7.jar"
mkdir -p "$ROOT/bin"
javac -encoding GBK -source 8 -target 8 -d "$ROOT/bin" -cp "$CP" \
  "$ROOT/src/com/llqqww/thinkjdbc/demo/"*.java
CP_WITH_BIN="$ROOT/bin:$CP"
javac -encoding UTF-8 -source 8 -target 8 -d "$ROOT/bin" -cp "$CP_WITH_BIN" \
  "$ROOT/scripts/HelloThinkJD.java"
