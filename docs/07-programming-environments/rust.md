# Rust on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Rust is a systems language focused on memory safety without a garbage
collector. Termux packages the compiler and Cargo together as **`rust`**.
**Use cases:** fast CLI tools, safe replacements for C utilities,
learning systems programming, and building libraries that other languages
can call.

## Objectives

- Install Rust and verify `rustc` and `cargo`.
- Know why `rustup` is not the right tool on Termux.
- Create, run, test and package a small Cargo project.
- Update or remove the toolchain.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- Several hundred MB of free storage (compiler + crates cache).

## Concepts

| Command | Provided by | Purpose |
|---|---|---|
| `rustc` | `rust` | The compiler |
| `cargo` | `rust` | Project scaffolding, builds, tests, publishing |
| `rustup` | **not for Termux** | Rust's desktop version manager |

Termux maintainers state it plainly: *"rustup is not for Termux and
should not be installed in Termux … the equivalent command which should
always be used instead is `pkg install rust`."* Use `pkg upgrade rust`
to get new compiler versions.

## Procedure

### 1. Installation

```bash
pkg install rust
```

### 2. Version verification

```bash
rustc --version    # prints "rustc 1.x.x" (varies by Termux release)
cargo --version    # prints "cargo 1.x.x" (varies by release)
```

### 3. Initial configuration

Cargo works out of the box. Optional, useful settings:

```bash
mkdir -p ~/.cargo
printf '[build]\njobs = 2\n' >> ~/.cargo/config.toml   # limit parallelism on low-RAM devices
cargo new --help                                        # see scaffolding options
```

Crates are cached under `~/.cargo/registry`; keep an eye on it with
`du -sh ~/.cargo`.

### 4. Creating a sample project

```bash
cargo new hello-rust
cd hello-rust
nano src/main.rs
```

```rust
use std::env;

fn main() {
    let who = env::args().nth(1).unwrap_or_else(|| "Termux".to_string());
    println!("Hello, {who}!");
    println!("Built with rustc on Android");
}
```

Add a test in `src/lib.rs`-style code if you like — Cargo projects ship
with a `tests/` convention and `cargo test` works immediately.

### 5. Running the practical example

```bash
cargo run                 # builds (if needed) and runs: "Hello, Termux!"
cargo run -- Android      # pass an argument: "Hello, Android!"
cargo build --release     # optimized binary in target/release/
cargo test                # runs any tests you added
```

First builds are noticeably slower while dependencies compile; later
builds are incremental. Exact timings and version banners vary by device.

## Updating and removing the environment

```bash
pkg upgrade rust           # update rustc/cargo through Termux (do this with pkg upgrade)
cargo install --list       # see crates you installed as binaries
pkg uninstall rust         # remove the toolchain
rm -rf ~/.cargo            # optionally reclaim the crate cache
```

Because Termux is a rolling release, upgrade Rust together with the rest
of the system (`pkg upgrade`) rather than pinning an old compiler.

## Common errors

| Symptom | Fix |
|---|---|
| `rustc: command not found` | `pkg install rust` (the package is not called `rustc` or `rustup`) |
| `rustup: command not found` / broken `~/.cargo/bin/rustup` | rustup is unsupported on Termux — remove `~/rustup-bak`-style leftovers and `pkg install rust` |
| `failed to run custom build command` for a crate | Missing C toolchain: `pkg install clang make` (and often `pkg-config`) |
| Build ends with `[Process completed (signal 9) - press Enter]` | Android killed the build — keep Termux foregrounded or run `termux-wake-lock`; also try `jobs = 2` to reduce memory use |
| `No space left on device` | Free storage: `pkg clean`, `cargo clean` in the project, remove `~/.cargo/registry` |
| `error: linker ... not found` | Ensure `clang` is installed; check `rustc --print sysroot` and `$PATH` |

## Troubleshooting

1. `cargo new probe && cd probe && cargo run` — fastest way to prove the
   toolchain works.
2. `cargo tree` — inspect the dependency graph of a project.
3. `cargo clean` then rebuild when outputs look stale.
4. `rustup show`-style diagnostics do not apply here; use
   `rustc --version --verbose` instead.

## Known limitations on Android

- No root/`sudo`; toolchain lives under `$PREFIX`, caches under `~/.cargo`.
- `rustup` toolchains and nightly switching are not the supported path —
  one compiler version from `pkg`.
- Crates that assume glibc, `fork()`-heavy daemons, or desktop-only
  system libraries may need patching; pure-Rust crates generally work.
- Long compiles can be killed in the background (chapter README); on
  low-memory phones, limit codegen units/jobs.
- Cross-compilation to other targets requires adding target libs, which
  on Termux is best attempted deliberately rather than assumed.
- The language and standard library work natively on Android — Termux
  users regularly `cargo new && cargo run` successfully.

## Security considerations

- Review crates before adding them; build scripts (`build.rs`) execute
  code during compilation.
- Commit `Cargo.lock` for reproducible builds and audit dependencies
  (`cargo audit` if you install that tool).
- Keep `rustc` updated — compiler and stdlib fixes arrive via `pkg
  upgrade`.

## References

- [Development Environments — Rust (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [termux/termux-packages (`packages/rust`)](https://github.com/termux/termux-packages/tree/master/packages/rust)
- [Rust documentation](https://doc.rust-lang.org/book/)
- [Cargo book](https://doc.rust-lang.org/cargo/)

---

[? Chapter overview](README.md)

