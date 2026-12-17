# 16. Maintenance and troubleshooting

## Packages cannot be downloaded

```bash
termux-change-repo
pkg update
```

Check your internet connection and try again later. Use only trusted mirrors.

## `Permission denied` for shared storage

Run:

```bash
termux-setup-storage
```

Then accept Android's permission prompt and check `~/storage/shared`.

## An add-on will not install or update

Check that the add-on came from the same source as the main Termux app. Do not mix F-Droid, GitHub, and other builds.

## A long-running process stops

Android manufacturers may restrict background activity. Check battery optimization for Termux and keep the phone connected to power for long jobs.

## A command is missing

Search the package repositories:

```bash
pkg search keyword
pkg install package-name
```

## Start fresh

Before removing Termux, back up important files. Uninstalling the app can remove its private home directory.

---

[← Previous guide](../15-advanced-workflows/README.md) | [Back to contents](../README.md) | [Next guide →](../17-practical-projects/README.md)
