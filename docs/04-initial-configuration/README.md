# 4. Initial configuration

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

Run this regularly. `pkg` is Termux's convenient interface for package management.

## Allow access to shared storage

```bash
termux-setup-storage
```

Android will display a permission prompt. After permission is granted, shared storage is normally available through:

```text
~/storage/shared
```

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

## Security considerations

- Only grant the storage permission you understand — it lets Termux
  scripts modify files the app may access.
- Keep `installed-packages.txt` free of personal information if you
  share it.

## References

- [Package Management (Termux Wiki)](https://wiki.termux.dev/wiki/Package_Management)
- [Android storage (Termux Wiki)](https://wiki.termux.dev/wiki/Internal_and_external_storage)

---

[← Previous guide](../03-installation/README.md) | [Back to contents](../README.md) | [Next guide →](../05-linux-fundamentals/README.md)
