# C and C++ on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Termux's C/C++ toolchain is LLVM-based: `clang`/`clang++` compile, `make`
and `cmake` drive builds, and `gdb` debugs. **Use cases:** systems
programming coursework, porting Unix tools, writing native libraries for
other languages (Python C extensions, Node native modules), and learning
how compilation really works.

## Objectives

- Install the compiler and build tools.
- Compile, run and debug a C program from the terminal.
- Build a small CMake project.
- Update or remove toolchain components safely.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- About 500 MB free for the full toolchain (`df -h ~`).

## Concepts

| Tool | Package | Role |
|---|---|---|
| `clang`, `clang++` | `clang` | C/C++ compiler (LLVM) |
| `make` | `make` | Runs `Makefile` build rules |
| `cmake` | `cmake` | Generates Makefiles for larger projects |
| `gdb` | `gdb` | Debugger |
| all of the above | `build-essential` | Convenience metapackage |

Termux's `build-essential` installs the essential development tools in
one go; the Termux Wiki recommends it (or at least `clang`, `make` and
`pkg-config`) before building native code.

## Procedure

### 1. Installation

```bash
pkg install clang make cmake gdb
# or, as a set:
pkg install build-essential
```

### 2. Version verification

```bash
clang --version     # prints "clang version 1x.x.x" (varies by release)
clang++ --version   # same compiler, C++ driver
make --version      # prints GNU Make 4.x
cmake --version     # prints cmake version 4.x
gdb --version       # prints GNU gdb 1x.x
```

### 3. Initial configuration

Nothing mandatory. Useful habits:

```bash
export CC=clang
export CXX=clang++
echo 'export CC=clang CXX=clang++' >> ~/.bashrc
```

Compiling on device is native (no emulation), so default flags work. Keep
projects under `~/projects` (see the chapter README).

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-c
cd ~/projects/hello-c
nano hello.c
```

```c
#include <stdio.h>

int main(int argc, char **argv) {
    const char *who = argc > 1 ? argv[1] : "Termux";
    printf("Hello, %s!\n", who);
    printf("Compiled with: %s\n",
#ifdef __clang__
           "clang"
#else
           "unknown compiler"
#endif
    );
    return 0;
}
```

A CMake version for practice:

```bash
nano CMakeLists.txt
```

```cmake
cmake_minimum_required(VERSION 3.10)
project(hello C)
add_executable(hello hello.c)
```

### 5. Running the practical example

Direct compilation:

```bash
clang -Wall -Wextra -o hello hello.c   # compile with warnings enabled
./hello                                 # prints "Hello, Termux!"
./hello Android                         # prints "Hello, Android!"
```

CMake build:

```bash
mkdir -p build && cd build
cmake ..                                # generates build files
make                                    # compiles
./hello                                 # runs the binary
```

Exact compiler banner text varies with the installed LLVM version.

## Updating and removing the environment

```bash
pkg upgrade clang make cmake gdb    # update the toolchain
pkg reinstall clang                 # repair a damaged compiler install
pkg uninstall cmake gdb             # drop components you no longer need
```

Do not remove `clang` if other packages (or Termux itself) build native
code — reinstall it with `pkg reinstall clang` if unsure.

## Common errors

| Symptom | Fix |
|---|---|
| `clang: command not found` | `pkg install clang`, then open a new session |
| `fatal error: 'stdio.h' file not found` | Install the package properly (`pkg reinstall clang`) or run `pkg upgrade` — headers come with the toolchain |
| `ld: library not found for -l...` | The library package is missing: `pkg search <name>` and install its `-dev`-style package if present |
| `make: command not found` | `pkg install make` |
| `cmake: command not found` | `pkg install cmake` |
| Build dies mid-way with `[Process completed (signal 9) - press Enter]` | Android killed the background build — keep Termux foregrounded or use `termux-wake-lock` |
| `Permission denied` running `./hello` | `chmod +x hello`, or run `./hello` from the directory it was built in |

## Troubleshooting

1. Compile a trivial file first to isolate toolchain problems:
   `clang -x c -o "$HOME/t" - <<< 'int main(void){return 0;}' && "$HOME/t"`
   (there is no `/tmp` in Termux — use `$PREFIX/tmp` or `$HOME`).
2. For linker errors, read the first error, not the last — later
   messages are usually cascades.
3. `pkg files clang` shows exactly which files the package owns.
4. Large projects: `make -j2` (keep some memory free on phones).

## Known limitations on Android

- No root/`sudo`; you cannot install to `/usr/local` — everything goes
  through `$PREFIX`.
- Desktop prebuilt binaries and Debian `.deb` files will not link or run:
  Termux uses Bionic libc, not glibc.
- Some upstream projects hardcode `/usr` paths or assume systemd/GNU-only
  APIs; expect to patch `configure`/CMake files occasionally.
- Kernel-level features (cgroups, namespaces, `ptrace` restrictions) may
  limit certain debugging/profiling tools; `gdb` works for ordinary
  programs but not for everything a desktop can debug.
- Android can kill long compiles (`[Process completed (signal 9) - press
  Enter]`) — see the chapter README.
- Compiling is fully native and reasonably fast; this environment is one
  of the best-supported on Termux.

## Security considerations

- Treat `Makefile`s and `CMakeLists.txt` from the internet as executable
  code — read them before running `make`.
- Compile with `-Wall -Wextra` and fix warnings; undefined behaviour is
  as dangerous on Android as anywhere else.
- Keep the toolchain updated for compiler security fixes.

## References

- [Development Environments — C (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [Building packages (termux-packages wiki)](https://github.com/termux/termux-packages/wiki/Building-packages)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [Clang documentation](https://clang.llvm.org/docs/)
- [CMake documentation](https://cmake.org/cmake/help/latest/)

---

[? Chapter overview](README.md)

