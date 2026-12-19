# 📘 1. Introduction

> [!NOTE]
> **⏱ 60-second summary:** This chapter explains what Termux is — an
> open-source terminal and Linux-like environment for Android that runs
> unrooted — where its files live, and how the app differs from the
> packages you install inside it. Understanding this layout up front
> prevents most beginner mistakes later in the guide.

## Overview

This chapter explains what Termux is, what it is not, and how it fits into
Android. Understanding the [architecture](../glossary.md#android-architecture-arm64-arm-x86_64)
prevents most beginner mistakes later in the guide.

## Objectives

After this chapter you will be able to:

- Describe what Termux provides on an Android device.
- Explain where Termux files live and why that matters.
- Recognize the difference between the Termux app and its packages.

## Requirements

- Nothing to install yet. Read this chapter before [Installation](../03-installation/README.md).

## Concepts

### What Termux is

Termux is an open-source terminal emulator and Linux environment for
Android. It runs **without [root](../glossary.md#root) access** and gives you:

- A real shell (bash) with standard Linux command-line tools.
- A package manager (`pkg` / `apt`) with thousands of pre-built packages.
- Compilers, interpreters, and development tools that run directly on the
  phone.

It is useful for learning command-line skills, writing code, managing
files, connecting to remote servers, and running local development tools.

<img src="../../assets/images/illust-what-is-termux.svg" alt="Illustration: a Linux terminal with a penguin inside a phone sandbox, walled off from Android apps" width="420">

### What Termux is not

- It is **not a full Linux distribution**. There is no separate Linux
  kernel; Termux runs on the Android kernel and uses Android's libraries.
- It is **not a desktop emulator**. Programs must be compiled for
  Android (Bionic libc), which is why you install packages from Termux's
  own repositories rather than copying software from Ubuntu or Debian.
- It does **not require or grant root**. Root tools exist in separate,
  optional repositories and are outside the scope of this guide.

| ❌ Don't | ✅ Do |
|---|---|
| Copy `.deb` packages from Ubuntu/Debian into Termux | Install packages with `pkg` from Termux's own repositories — they are built for Android (Bionic libc) |
| Expect `sudo` or root to manage the system | Work as the app's unprivileged user — Termux needs no root |

### How Termux works

When you install the Termux app, it ships a small *bootstrap* — a minimal
set of packages that starts a working shell environment. Everything you
install afterwards lives inside the app's private storage:

| Path | Purpose |
|---|---|
| `/data/data/com.termux/files/home` | Your home directory, written as `~` |
| `/data/data/com.termux/files/usr` | The Termux prefix, written as [`$PREFIX`](../glossary.md#home-and-prefix) — binaries, libraries, and packages install here |
| `$PREFIX/bin` | Where installed commands (like `python`) are placed |
| `~/storage/shared` | Android shared storage, only after you run `termux-setup-storage` |

Because packages install into `$PREFIX` instead of system directories
like `/usr`, Termux works on a standard, unrooted phone.

### Termux and the Android relationship

- The **Termux app** (the terminal window you open) and the **packages
  you install inside it** are updated separately: the app through its
  installation source ([F-Droid](../glossary.md#f-droid-and-github-releases),
  GitHub), the packages through `pkg upgrade`.
- Android restricts background processes and file access. These
  restrictions are covered in
  [Requirements and compatibility](../02-requirements-and-compatibility/README.md)
  and [Storage and permissions](../12-storage-and-permissions/README.md).
- Add-on apps (Termux:API, Termux:Styling, and others) are separate APKs
  that must come from the **same source** as the main app.

## Verification

Open Termux and check the environment:

```bash
echo $PREFIX
uname -a
```

Expected results:

- `$PREFIX` prints `/data/data/com.termux/files/usr`.
- `uname -a` prints Linux kernel information that includes `Android`.
  The exact kernel version depends on your device and will differ.

## Practical example

Run a few commands to confirm the shell works:

```bash
whoami
pwd
ls -la
```

You should see your Termux user (a numeric UID in the app sandbox), your
home directory, and its default files.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Run the verification commands, then inspect where Termux keeps its
files:

```bash
echo $PREFIX
ls -la $PREFIX/bin | head -10
```

You should see the prefix path printed, followed by the first few
installed commands — if `bin` looks empty or the path is wrong, the
bootstrap did not complete (see Common errors below).

</details>

## Common errors

| Symptom | Meaning |
|---|---|
| `pkg: command not found` | The bootstrap did not complete; reinstall Termux from an official source |
| `Permission denied` on common paths | Android storage permission missing — see [Storage and permissions](../12-storage-and-permissions/README.md) |
| Terminal closes immediately | Incomplete installation; reinstall the APK |

## Troubleshooting

If the shell does not start, update the app itself (not `pkg`) following
[Installation](../03-installation/README.md). Package commands cannot fix
a broken app installation.

## Security considerations

Termux scripts run with your full application permissions. Treat any
command you paste into the terminal like a program you are choosing to
run: read it first, especially when it downloads content.

## References

- [Termux project](https://termux.dev/)
- [Termux application repository](https://github.com/termux/termux-app)
- [Termux file system layout](https://github.com/termux/termux-packages/wiki/Termux-file-system-layout)
- [Differences from Linux (Termux Wiki)](https://wiki.termux.dev/wiki/Differences_from_Linux)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Installing software from Ubuntu/Debian** → install with `pkg` from Termux's repositories instead — foreign binaries expect `/usr` and glibc, which Android does not provide.
> - **Trying to fix a broken app install with `pkg upgrade`** → update the app itself from its installation source instead — packages and the app update separately.
> - **Expecting `sudo` or root** → work as the unprivileged app user — Termux is designed to run on a standard, unrooted phone.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `echo $PREFIX` | print the Termux prefix path |
| `uname -a` | show kernel information (should include `Android`) |
| `whoami` | show your Termux user (a numeric UID) |
| `pwd` | print the current working directory |
| `ls -la` | list files in the current directory with details |

[Back to contents](../README.md) | [Next guide →](../02-requirements-and-compatibility/README.md)
