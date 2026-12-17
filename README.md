# CSDN vSphere Java 示例

`Demo/src` 包含使用 VMware vSphere SDK 的 Java 示例，所需 SDK JAR 位于 `Demo/lib`。

## 离线编译

使用 JDK 8，并通过 `javac -version` 确认当前编译器版本以 `1.8` 开头。示例依赖随 JDK 8 提供的
JAX-WS API。JDK 11 已移除这些模块。参见 [Oracle JDK 11 迁移指南](https://docs.oracle.com/en/java/javase/11/migrate/)。

在仓库根目录运行以下命令。

```sh
bash Demo/build.sh
```

脚本按 UTF-8 编译 `Demo/src`，使用 `Demo/lib` 中的 JAR，将字节码写入 `Demo/build/classes`。
可以从其他目录通过脚本的绝对路径调用。
