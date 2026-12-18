# Java on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Termux packages OpenJDK as `openjdk-17`, `openjdk-21` and (in current
repositories) `openjdk-25`, providing both `java` (runtime) and `javac`
(compiler). **Use cases:** university coursework, learning the language,
running or building JVM tools and libraries, and Android-related tooling
that needs a JDK.

## Objectives

- Install a JDK and confirm `java`/`javac` respond.
- Set `JAVA_HOME` correctly for Termux paths.
- Compile and run a small program.
- Understand how JDK packages interact and how to remove them.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- Several hundred megabytes of free storage — JDKs are large; check
  `df -h ~` first.

## Concepts

- Package names are versioned: `openjdk-17`, `openjdk-21` (verify what is
  available on your device with `pkg search openjdk`).
- The JDK installs under `$PREFIX/lib/jvm/`, for example
  `$PREFIX/lib/jvm/java-21-openjdk`. The exact directory name changes
  between versions, so read it from your device rather than copying a
  path from a guide.
- Only one JDK provides the `java`/`javac` commands at a time; when two
  are installed, Termux uses `update-alternatives` to pick the active one.
- Build tools: `maven` and `gradle` are separate packages (see
  [maven.md](maven.md)).

## Procedure

### 1. Installation

```bash
pkg install openjdk-17     # LTS, widely compatible
# or
pkg install openjdk-21     # newer LTS
```

### 2. Version verification

```bash
java --version      # prints "openjdk 17.x.x" / "openjdk 21.x.x" etc.
javac --version     # prints "javac 17.x.x" / "javac 21.x.x" etc.
```

### 3. Initial configuration

Find the installed JDK home on your device:

```bash
ls $PREFIX/lib/jvm/
```

Then export it in `~/.bashrc` (adjust the directory name to what `ls`
showed):

```bash
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export PATH="$JAVA_HOME/bin:$PATH"
```

Reload with `source ~/.bashrc`. If two JDKs are installed, switch the
provider of `java`/`javac` with `update-alternatives --config java`.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-java/src
cd ~/projects/hello-java
nano src/Hello.java
```

```java
public class Hello {
    public static void main(String[] args) {
        String who = args.length > 0 ? args[0] : "Termux";
        System.out.println("Hello, " + who + "!");
        System.out.println("Java home: " + System.getProperty("java.home"));
    }
}
```

### 5. Running the practical example

```bash
javac -d out src/Hello.java   # compile into the out/ directory
java -cp out Hello            # run: prints "Hello, Termux!" plus the JVM home
java -cp out Hello Android    # pass an argument: "Hello, Android!"
```

Exact version strings and the `java.home` path vary by device and
package version.

## Updating and removing the environment

```bash
pkg upgrade openjdk-17          # update an installed JDK
pkg uninstall openjdk-17        # remove it (projects then need another JDK)
apt autoremove                  # drop dependencies nothing uses any more
```

If a build tool pulled in a JDK you did not ask for, check with
`apt rdepends --installed <package>` before removing anything shared.

## Common errors

| Symptom | Fix |
|---|---|
| `Unable to locate package openjdk-...` | Run `pkg search openjdk` — available versions change over time |
| `java: command not found` after install | Open a new session or `source ~/.bashrc`; check `echo $PATH` |
| `JAVA_HOME is not defined` in Maven/Gradle | Export `JAVA_HOME` as shown above and restart the build tool |
| `Unsupported class file major version` | The project needs a newer JDK than the active one — install it and switch with `update-alternatives --config java` |
| `UnsupportedClassVersionError` at runtime | Compiled with a newer JDK than the one running it — align both |
| Install fails with a 404 / hash mismatch | `termux-change-repo`, then `pkg update` and retry |

## Troubleshooting

1. `command -v java javac` — confirm both resolve under `$PREFIX/bin`.
2. `java -XshowSettings:properties -version 2>&1 | grep -i java.home`
   prints the JVM's actual home directory.
3. Keep `df -h ~` in mind: JDKs plus build caches can consume a lot of
   the app's storage; clean with `pkg clean` and remove unused JDKs.

## Known limitations on Android

- No root/`sudo`; nothing is installed to `/usr/lib/jvm`.
- GUI-dependent parts of the JDK (Swing/AFX windows, some font
  subsystems) will not display without an X server — headless programs
  and tools work fine.
- Long builds and Gradle downloads are vulnerable to Android's background
  killing of processes (`[Process completed (signal 9) - press Enter]`);
  keep Termux foregrounded or run `termux-wake-lock`.
- Android application builds (Android Gradle Plugin, SDK) are a separate,
  much heavier setup; a plain JDK works for ordinary Java projects.
- Memory is limited on phones: large Gradle/Maven builds may be slow or
  fail on low-RAM devices.

## Security considerations

- Download dependencies only from Maven Central or other repositories you
  trust; build scripts execute arbitrary code.
- Do not run unsigned `.jar` files from unknown sources.
- Keep the JDK upgraded — OpenJDK updates include security fixes.

## References

- [Development Environments — Java (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [OpenJDK](https://openjdk.java.net/)
- [Java documentation (Oracle)](https://docs.oracle.com/en/java/javase/)

---

[? Chapter overview](README.md)

