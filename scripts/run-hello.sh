#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/java-8-openjdk-amd64}"
export PATH="$JAVA_HOME/bin:$PATH"
"$ROOT/scripts/compile.sh"
CP="$ROOT/bin:$ROOT/lib/deps/thinkjdbc.jar:$ROOT/lib/deps/commons-dbutils.jar:$ROOT/lib/deps/mysql-connector.jar:$ROOT/lib/fastjson-1.2.38.jar"
exec java -cp "$CP" scripts.HelloThinkJD
