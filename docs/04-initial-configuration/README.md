# ⚙️ 4. Initial configuration

> [!NOTE]
> **⏱ 60-second summary:** A fresh install needs four steps — update
> packages, grant storage access, install starter tools, and record a
> package baseline. Doing them now gives you a working, documented
> environment that the rest of the guide builds on.

## Overview

A fresh Termux install needs four things: updated packages, storage
permission, starter tools, and a documented baseline. This chapter walks
through each one.

## Objectives

After this chapter you will be able to:

- Update the base system and explain what `pkg` does.
- Grant and verify shared-storage access.
- Install and verify starter tools.
- Record your package baseline for backups.

## Requirements

- Termux installed — see [Installation](../03-installation/README.md).

## Update the base system

```bash
pkg update && pkg upgrade
```

Run this regularly. `pkg` is Termux's convenient interface for [package management](../glossary.md#package-manager-pkg-and-apt).

## Allow access to shared storage

```bash
termux-setup-storage
```

Android will display a permission prompt. After permission is granted, shared storage is normally available through:

```text
~/storage/shared
```

| ❌ Don't | ✅ Do |
|---|---|
| Skip `termux-setup-storage` and wonder why `~/storage/shared` is missing | Run it once and accept the Android prompt — shared storage only exists after you grant it |
| Grant storage access you don't understand | Review what Termux can reach first — scripts can modify any file the app is allowed to access |

Check it with:

```bash
ls ~/storage/shared
```

Only grant permissions you understand. Termux scripts can modify files that the app is allowed to access.

## Install useful starter tools

```bash
pkg install git python nano curl wget openssh
```

Confirm installations:

```bash
which git
python --version
ssh -V
```

## Change a package mirror if downloads fail

```bash
termux-change-repo
```

Choose a reliable mirror, then retry the package command. Keep the default selection if downloads are working.

## Keep your environment documented

Record the packages you intentionally install. A simple list can be generated with:

```bash
pkg list-installed > installed-packages.txt
```

Do not commit private paths, tokens, passwords, or personal device information.

## Verification

The chapter is complete when all of these succeed:

```bash
pkg list-installed | head -5     # package system responds
ls ~/storage/shared              # storage permission granted
python --version                 # starter tools installed
git --version
```

If `ls ~/storage/shared` fails, re-run `termux-setup-storage` and accept
the Android prompt. Details are in
[Storage and permissions](../12-storage-and-permissions/README.md).

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Run the full verification sequence in one go:

```bash
pkg list-installed | head -5
ls ~/storage/shared
python --version
git --version
```

You should see the first few installed package names, a listing of your
shared storage folders (Downloads, DCIM, and so on), and version
strings for Python and Git. If the storage listing fails, re-run
`termux-setup-storage` and accept the prompt.

</details>

## Security considerations

- Only grant the storage permission you understand — it lets Termux
  scripts modify files the app may access.
- Keep `installed-packages.txt` free of personal information if you
  share it.

## References

- [Package Management (Termux Wiki)](https://wiki.termux.dev/wiki/Package_Management)
- [Android storage (Termux Wiki)](https://wiki.termux.dev/wiki/Internal_and_external_storage)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Skipping `termux-setup-storage`** → run it once right after install — `~/storage/shared` does not exist until Android grants the permission.
> - **Running package updates only occasionally** → run `pkg update && pkg upgrade` regularly — the bootstrap ships with older packages that need refreshing.
> - **Changing the mirror while downloads work** → keep the default selection — `termux-change-repo` is only for when downloads fail.
> - **Committing `installed-packages.txt` unchanged** → scrub personal paths and device details first — the file is safe to share only after that.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `pkg update && pkg upgrade` | refresh package lists and install all updates |
| `termux-setup-storage` | request shared-storage permission from Android |
| `ls ~/storage/shared` | list files in Android shared storage |
| `pkg install git python nano curl wget openssh` | install the starter tool set |
| `termux-change-repo` | switch to a different package mirror |
| `pkg list-installed > installed-packages.txt` | save your package baseline for backups |

[← Previous guide](../03-installation/README.md) | [Back to contents](../README.md) | [Next guide →](../05-linux-fundamentals/README.md)
