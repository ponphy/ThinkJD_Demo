# ThinkJD Demo

## Cursor Cloud specific instructions

This is an Eclipse-based Java demo/test project for the [ThinkJD (ThinkJDBC)](https://github.com/Leytton/ThinkJD) library. There is no Maven/Gradle build system; compilation and execution use `javac`/`java` with classpath JARs.

### Services

| Service | Details |
|---------|---------|
| MySQL 8.0 | Must run on `127.0.0.1:3306`, user `root`, password `root`. Database `thinkjdbc` with tables `jd_user` and `jd_gold` (prefix `jd_`). |

### Starting MySQL

```bash
sudo service mysql start
sudo chmod 755 /var/run/mysqld
```

### Compiling

```bash
cd /workspace
javac -encoding GBK -cp "lib/thinkjdbc-1.4.2_10.jar:lib/HikariCP-2.7.2.jar:lib/fastjson-1.2.38.jar:lib/slf4j-api-1.7.7.jar:lib/mysql-connector-j-8.0.33.jar:lib/junit-4.13.2.jar:lib/hamcrest-core-1.3.jar:lib/commons-dbutils-1.6.jar" -d bin src/com/llqqww/thinkjdbc/demo/*.java
```

### Running Tests (JUnit 4)

```bash
java -cp "bin:lib/thinkjdbc-1.4.2_10.jar:lib/HikariCP-2.7.2.jar:lib/fastjson-1.2.38.jar:lib/slf4j-api-1.7.7.jar:lib/mysql-connector-j-8.0.33.jar:lib/junit-4.13.2.jar:lib/hamcrest-core-1.3.jar:lib/commons-dbutils-1.6.jar" org.junit.runner.JUnitCore com.llqqww.thinkjdbc.demo.ThinkJDUnitTest
```

### Running the Main Demo

```bash
java -cp "bin:lib/thinkjdbc-1.4.2_10.jar:lib/HikariCP-2.7.2.jar:lib/fastjson-1.2.38.jar:lib/slf4j-api-1.7.7.jar:lib/mysql-connector-j-8.0.33.jar:lib/junit-4.13.2.jar:lib/hamcrest-core-1.3.jar:lib/commons-dbutils-1.6.jar" com.llqqww.thinkjdbc.demo.ThinkJDTest
```

### Important Notes

- Source files are GBK-encoded (Chinese comments); always use `-encoding GBK` when compiling.
- The bundled `ThinkJDBC-1.1.2.jar` is outdated and missing the `Column` annotation class. Use `thinkjdbc-1.4.2_10.jar` (downloaded from Maven Central) instead.
- Additional JARs not in the original repo but required at runtime: `mysql-connector-j-8.0.33.jar`, `junit-4.13.2.jar`, `hamcrest-core-1.3.jar`, `commons-dbutils-1.6.jar`.
- 6 of the 17 JUnit tests are intentional `fail("Not yet implemented")` stubs; 1 test (`testStartTrans`) fails due to MySQL 8 + Java 21 BigInteger/Long cast incompatibility with ThinkJDBC 1.4.2. These are pre-existing issues, not environment problems.
- The `ThinkJDTest.main()` demo uses `fetchSql(true)` (debug/SQL-print mode) which intentionally does not execute statements and returns 0/null, causing a NullPointerException after the first few lines. This is by design.
