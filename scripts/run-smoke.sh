#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
JAVA8="${JAVA8_HOME:-/usr/lib/jvm/java-8-openjdk-amd64}"
JAVA="${JAVA8}/bin/java"
if [[ ! -x "$JAVA" ]]; then
  JAVA=java
fi
bash "$ROOT/scripts/build.sh"
CP="$ROOT/lib/thinkjdbc-1.4.6_17.jar:$ROOT/lib/commons-dbutils-1.7.jar:$ROOT/lib/fastjson-1.2.38.jar:$ROOT/lib/mysql-connector-j-8.0.33.jar:$ROOT/bin"
cd "$ROOT"
exec "$JAVA" -cp "$CP" com.llqqww.thinkjdbc.demo.SmokeTest
