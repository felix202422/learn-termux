# Maven on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Maven is the standard build tool for Java projects: it compiles code,
manages dependencies, runs tests and packages results from a single
`pom.xml`. Termux provides it as the `maven` package (command: `mvn`),
which depends on an OpenJDK package. **Use cases:** reproducible Java
builds, course projects that specify Maven, and sharing Java code with a
standard layout.

## Objectives

- Install Maven with a JDK and verify `mvn`.
- Set `JAVA_HOME` so Maven finds the right JVM.
- Build a small project into a runnable JAR.
- Update and remove Maven without breaking Java.

## Requirements

- [java.md](java.md) — Maven needs a JDK (`openjdk-17` or `openjdk-21`;
  the package pulls in the JDK it was built against, but check your
  system with `pkg search openjdk`).
- Completed [Package management](../06-package-management/README.md).

## Concepts

- Maven reads `pom.xml`, downloads dependencies into `~/.m2/repository`
  and writes build output to `target/`.
- The Termux `maven` package symlinks `mvn` into `$PREFIX/bin`.
- First builds download plugins from Maven Central — expect network use
  and some minutes on a phone.

## Procedure

### 1. Installation

```bash
pkg install maven          # installs mvn; a JDK dependency comes with it
```

If you also want an explicit JDK of your own choosing:

```bash
pkg install openjdk-21
```

### 2. Version verification

```bash
mvn --version    # prints the Maven version, Java version and OS details
java --version   # confirms the JDK Maven will use
```

The exact version strings vary with the Termux release.

### 3. Initial configuration

Point Maven at your JDK in `~/.bashrc` (adjust the directory name to
what `ls $PREFIX/lib/jvm/` shows on your device):

```bash
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export PATH="$JAVA_HOME/bin:$PATH"
```

Then `source ~/.bashrc` and re-run `mvn --version` — it should list the
same Java home. Watch the local repository grow with `du -sh ~/.m2`.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-maven/src/main/java/example
cd ~/projects/hello-maven
nano pom.xml
```

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
  <modelVersion>4.0.0</modelVersion>

  <groupId>com.example</groupId>
  <artifactId>hello-maven</artifactId>
  <version>1.0.0</version>
  <packaging>jar</packaging>

  <properties>
    <maven.compiler.source>17</maven.compiler.source>
    <maven.compiler.target>17</maven.compiler.target>
    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
  </properties>
</project>
```

```bash
nano src/main/java/example/Hello.java
```

```java
package example;

public class Hello {
    public static void main(String[] args) {
        String who = args.length > 0 ? args[0] : "Termux";
        System.out.println("Hello, " + who + "!");
    }
}
```

### 5. Running the practical example

```bash
mvn package              # compile, run any tests, build target/*.jar
ls target/*.jar          # shows the produced JAR name
java -jar target/hello-maven-1.0.0.jar           # "Hello, Termux!"
java -jar target/hello-maven-1.0.0.jar Android   # "Hello, Android!"
```

The first `mvn package` downloads plugins (progress output varies); later
runs are much faster. Adjust the JAR name to what `ls` printed. To use a
library, declare it in `<dependencies>` in `pom.xml` (for a one-off
download test: `mvn dependency:get -Dartifact=group:artifact:version`).

## Updating and removing the environment

```bash
pkg upgrade maven             # update Maven (and its JDK dependency) via pkg
pkg uninstall maven           # remove Maven; keep the JDK if you still want java/javac
```

Report outdated project dependencies with
`mvn versions:display-dependency-updates`. Remove the local repository
only when you need space: `rm -rf ~/.m2/repository` (everything is
re-downloaded on demand).

## Common errors

| Symptom | Fix |
|---|---|
| `mvn: command not found` | `pkg install maven`, then open a new session |
| `JAVA_HOME is not defined correctly` | Export `JAVA_HOME` to the directory under `$PREFIX/lib/jvm/` that actually exists |
| `Unsupported class file major version` | Your `pom.xml` targets a newer Java than the active JDK — align `<maven.compiler.*>` with `java --version` |
| `Could not transfer artifacts ... Connection refused/timeout` | Network problem reaching Maven Central — retry, check connectivity |
| `No space left on device` during build | Free storage: `pkg clean`, delete `~/.m2/repository` or old `target/` directories |
| Build killed with `[Process completed (signal 9) - press Enter]` | Android stopped a long build — keep Termux foregrounded or run `termux-wake-lock` |
| `plugin ... not found` on a very old `pom.xml` | Ancient POMs reference plugins that no longer exist — update the POM to current plugin versions |

## Troubleshooting

1. `mvn -v` — Maven version, Java home and OS in one line; start here.
2. `mvn -e package` (or `-X` for verbose) when a build fails.
3. `mvn help:effective-pom` shows the merged configuration; if downloads
   fail, distinguish network problems (`~/.m2/repository` untouched) from
   permission/storage problems (`du -sh ~/.m2`).

## Known limitations on Android

- No root/`sudo`; everything lives in `~` and `$PREFIX`.
- Memory and storage are limited: large multi-module builds may be slow
  or run out of memory — build modules individually if needed.
- Android can kill long-running builds (`[Process completed (signal 9) -
  press Enter]`) and desktop-only plugins (GUI, systemd, `/usr` paths)
  may fail — keep Termux foregrounded; plain compile/test/package
  plugins work fine.
- Android Gradle Plugin / SDK builds are out of scope here — Maven
  builds ordinary Java projects well on Termux.

## Security considerations

- Maven plugins and dependencies execute code during builds; use
  repositories you trust (Maven Central by default) and review new
  dependencies.
- Keep `~/.m2` private — it can contain repository credentials
  (`~/.m2/settings.xml`).
- Run `mvn versions:...`/dependency updates regularly to pick up fixes.

## References

- [termux/termux-packages (`packages/maven`)](https://github.com/termux/termux-packages/tree/master/packages/maven)
- [Development Environments — Java (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [Maven documentation](https://maven.apache.org/guides/)

---

[? Chapter overview](README.md)

