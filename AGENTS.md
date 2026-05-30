# AGENTS.md

## Cursor Cloud specific instructions

### Product overview

ThinkJD_Demo is an Eclipse-style Java 8 demo for [ThinkJDBC](https://github.com/Leytton/ThinkJD). There is no HTTP server; end-to-end validation means **Java + MySQL** on port **3306**, database **`thinkjdbc`**, credentials **`root` / `root`**, table prefix **`jd_`**.

### Services

| Service | Required | Notes |
|---------|----------|--------|
| MySQL 8 | Yes | `sudo service mysql start`. App connects via TCP: `mysql -h 127.0.0.1 -uroot -proot`. Socket-only `mysql -uroot` may fail with permission denied for non-root OS users. |
| JVM (Java 8) | Yes | Use `/usr/lib/jvm/java-8-openjdk-amd64`. Java 21 compiles but `M.add()` can throw `ClassCastException` (BigInteger vs Long) with MySQL 8 generated keys. |

### Dependencies

The repo vendors old `lib/ThinkJDBC-1.1.2.jar`, which does **not** match the demo sources. Runtime/build uses **`lib/thinkjdbc-1.4.6_17.jar`** plus `commons-dbutils`, `mysql-connector-j`, `fastjson`, JUnit 4 (see `scripts/build.sh`).

Initial DB schema/seed: `scripts/init-thinkjdbc.sql` (apply with `sudo mysql --defaults-file=/etc/mysql/debian.cnf < scripts/init-thinkjdbc.sql` if root password is not yet `root`).

### Build and run

Standard commands (also wrapped in scripts):

- **Build:** `bash scripts/build.sh` (GBK source encoding; patches compile-only compatibility for ThinkJDBC 1.4.x `throws Exception`; output in `bin/`).
- **Smoke / hello-world CRUD:** `bash scripts/run-smoke.sh` (expects `SMOKE_OK` on stdout).
- **Full JUnit suite:** `JAVA8=/usr/lib/jvm/java-8-openjdk-amd64; CP=lib/thinkjdbc-1.4.6_17.jar:lib/commons-dbutils-1.7.jar:lib/fastjson-1.2.38.jar:lib/mysql-connector-j-8.0.33.jar:lib/junit-4.13.2.jar:lib/hamcrest-core-1.3.jar:bin; $JAVA8/bin/java -cp "$CP" org.junit.runner.JUnitCore com.llqqww.thinkjdbc.demo.ThinkJDUnitTest` — many tests call `fetchSql(true)` and intentionally throw SQL-debug `Exception`s; several `fail("Not yet implemented")` stubs remain.

`thinkjdbc.properties` in the repo root must include `dataSource.driverClassName=com.mysql.cj.jdbc.Driver` for MySQL 8 Connector/J when ThinkJDBC auto-loads that file.

### Lint

No ESLint/Checkstyle in repo. Closest check: successful `scripts/build.sh` compile.
