#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEPS="$ROOT/lib/deps"
mkdir -p "$DEPS"
fetch() {
  local url="$1" out="$2"
  curl -fsSL -o "$out" "$url"
}
fetch "https://repo1.maven.org/maven2/com/llqqww/thinkjdbc/1.4.2_10/thinkjdbc-1.4.2_10.jar" "$DEPS/thinkjdbc.jar"
fetch "https://repo1.maven.org/maven2/commons-dbutils/commons-dbutils/1.6/commons-dbutils-1.6.jar" "$DEPS/commons-dbutils.jar"
# 5.1.x driver avoids BigInteger/Long cast issues with ThinkJDBC insert on MariaDB
fetch "https://repo1.maven.org/maven2/mysql/mysql-connector-java/5.1.49/mysql-connector-java-5.1.49.jar" "$DEPS/mysql-connector.jar"
fetch "https://repo1.maven.org/maven2/junit/junit/4.13.2/junit-4.13.2.jar" "$DEPS/junit.jar"
fetch "https://repo1.maven.org/maven2/org/hamcrest/hamcrest-core/1.3/hamcrest-core-1.3.jar" "$DEPS/hamcrest.jar"
