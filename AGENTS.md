# AGENTS.md

## Cursor Cloud specific instructions

### 项目性质

这是 **ThinkJD / ThinkJDBC** 的 Eclipse 演示工程（非 Web 应用）。核心流程是 Java 进程通过 JDBC 连接 **MySQL/MariaDB** 执行 CRUD。仓库内 `lib/ThinkJDBC-1.1.2.jar` 与源码 API 不匹配；开发/测试请使用 **`lib/deps/`**（由 `scripts/download-deps.sh` 下载，ThinkJDBC **1.4.2_10**）。

### 依赖与编译

- **Java 8**（`openjdk-8-jdk-headless`）：ThinkJDBC 在 JDK 21 上插入自增主键可能触发 `BigInteger`/`Long` 转换异常。
- 运行 `bash scripts/download-deps.sh`（含 `mysql-connector-java` **5.1.49**，与 MariaDB + ThinkJDBC 兼容）。
- 编译：`bash scripts/compile.sh`（演示源码 GBK；`scripts/HelloThinkJD.java` 为 UTF-8）。
- 勿依赖 `.classpath` 中的 `/ThinkJD` Eclipse 工程引用。

### 数据库（必须）

- 连接：`jdbc:mysql://127.0.0.1:3306/thinkjdbc`，用户 `root`，密码 `root`。
- Cloud VM 上 **systemd 通常不可用**；MariaDB 需手动启动，例如：
  `sudo mysqld_safe --datadir=/var/lib/mysql &`（安装：`sudo apt-get install -y mariadb-server`）。
- 初始化：`mysql -uroot -proot < scripts/init-db.sql`

### 运行与验证

| 操作 | 命令 |
|------|------|
| 环境冒烟（查/增/读/删） | `bash scripts/run-hello.sh` |
| JUnit | 先 `compile.sh`，再 `JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64 java -cp "bin:lib/deps/*:lib/fastjson-1.2.38.jar" org.junit.runner.JUnitCore com.llqqww.thinkjdbc.demo.ThinkJDUnitTest` |
| 原始 `ThinkJDTest` main | 多处 `fetchSql(true)` 会**故意抛 SQL 调试异常**；完整 CRUD 用 `run-hello.sh` |

### 测试说明

- `ThinkJDUnitTest` 中约 7 个方法为 `fail("Not yet implemented")`，失败属预期。
- `testStartTrans` 故意回滚，出现 `Transaction Rollback Test` 为正常行为。

### Lint

无 ESLint/Checkstyle；以 `javac`（Java 8）编译通过为准。
