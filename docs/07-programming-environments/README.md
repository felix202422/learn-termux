# 7. Programming environments

## Overview

Termux ships complete, native toolchains for the languages you are most
likely to want: shells, Python, Java, C/C++, JavaScript, PHP, Ruby, Go and
Rust, plus build tools such as `make`, `cmake` and Maven. Each environment
is installed with `pkg` and lives entirely inside `$PREFIX`
(`/data/data/com.termux/files/usr`) — no root, no containers, no desktop
Linux required.

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Objectives

After this chapter you will be able to:

- Install and verify a language toolchain with `pkg`.
- Create, run, update and remove a small project for that language.
- Recognise the Android-specific limits that affect every toolchain.
- Choose the right environment for a task instead of installing all of them.

## Requirements

- Completed [Package management](../06-package-management/README.md)
  (`pkg update && pkg upgrade` first).
- Roughly 1 GB of free storage if you install several toolchains —
  check with `df -h ~`.

## Environments at a glance

| Environment | Guide | Package name(s) | Typical use case |
|---|---|---|---|
| Bash & Zsh | [bash-and-zsh.md](bash-and-zsh.md) | `bash` (preinstalled), `zsh` | Automation, interactive shell setup |
| Python | [python.md](python.md) | `python` | Scripts, data work, backends, learning |
| Java | [java.md](java.md) | `openjdk-17`, `openjdk-21` | JVM apps, Android tooling, courses |
| C and C++ | [c-and-cpp.md](c-and-cpp.md) | `clang`, `make`, `cmake`, `gdb` | Systems code, native libraries, ports |
| JavaScript (Node.js) | [javascript-nodejs.md](javascript-nodejs.md) | `nodejs` or `nodejs-lts` | Servers, CLI tools, web backends |
| PHP and Composer | [php-composer.md](php-composer.md) | `php`, `composer` | Web apps, shared hosting code |
| Ruby | [ruby.md](ruby.md) | `ruby` | Scripts, gems, web frameworks |
| Go | [go.md](go.md) | `golang` | Single-binary services and CLIs |
| Rust | [rust.md](rust.md) | `rust` | Performance-critical tools, safe systems code |
| Maven | [maven.md](maven.md) | `maven` (needs a JDK) | Reproducible Java builds |

Package names come from the official Termux repositories
(`pkg search <keyword>` to confirm what is available on your device). They
are **not** the same as Debian/Ubuntu package names.

## Android limitations that apply to all environments

1. **No root, no `sudo`.** You are an ordinary user of the Termux app
   sandbox. Anything that needs `sudo` or writes outside `$PREFIX` and `~`
   will fail.
2. **Bionic, not glibc.** Termux packages are compiled against Android's
   Bionic libc. Desktop Linux binaries and `.deb` files from Debian/Ubuntu
   do not work — always install with `pkg`.
3. **Different paths.** There is no `/usr`; everything lives under
   `$PREFIX`. Scripts copied from desktop guides may need their paths
   adjusted (Termux's bash uses the shebang
   `#!/data/data/com.termux/files/usr/bin/bash`).
4. **Android kills background processes.** On Android 12 and newer a long
   build or download left in the background can end with
   `[Process completed (signal 9) - press Enter]`. Keep Termux in the
   foreground for long jobs, or run `termux-wake-lock` first (release it
   with `termux-wake-unlock`).
5. **GUI tools need a display.** Programs that open windows will not work
   in the plain terminal; X11/GUI apps require the optional `x11-repo`
   and a companion X server app. Command-line toolchains in this chapter
   work fine without one.
6. **Rolling release.** There is one version of each package. Upgrade with
   `pkg upgrade` regularly rather than pinning old versions.

## Editors

```bash
pkg install nano
nano notes.txt
```

You can install Vim as an alternative:

```bash
pkg install vim
```

Both editors run fully in the terminal; press `Ctrl+O` then `Ctrl+X` to
save and exit in `nano`, `:wq` in `vim`.

## Keep projects organized

```bash
mkdir -p ~/projects
cd ~/projects
```

Use one directory per project and add a `README`, a `.gitignore` and setup
instructions to projects you share. Isolating dependencies matters more on
Termux than on a desktop: for Python, use a virtual environment per
project (see [python.md](python.md)); for Node.js, prefer local
`npm install` over `-g`; for Java, keep a `pom.xml` per project (see
[maven.md](maven.md)).

## Verification

```bash
command -v python java javac clang node npm php ruby go rustc cargo mvn
```

Each tool you have installed prints its path under `$PREFIX/bin`; the
others stay silent until installed. Version checks for each toolchain are
in its own guide.

## Where to go next

- Version control for your projects is **chapter 08,
  [Git and GitHub](../08-git-and-github/README.md)**.
- Storing data is **chapter 09, [Databases](../09-databases/README.md)**
  (SQLite and PostgreSQL).

## Security considerations

- Install toolchains only from Termux's own repositories; code you build
  and `pip`/`npm`/`gem` packages you install run with your Termux
  privileges.
- Review scripts before running them, especially ones fetched from the
  internet and piped into a shell (`curl ... | sh`).
- Keep the environment upgraded: `pkg update && pkg upgrade`.

## References

- [Development Environments (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [Getting started (Termux Wiki)](https://wiki.termux.dev/wiki/Getting_started)
- [termux/termux-packages](https://github.com/termux/termux-packages)

---

[← Previous guide](../06-package-management/README.md) | [Back to contents](../README.md) | [Next guide →](../08-git-and-github/README.md)
