# 16. Maintenance and troubleshooting

## Overview

This chapter covers keeping a Termux installation healthy: updates,
backups, recovery, and fixes for the problems that occur most often.

## Objectives

After this chapter you will be able to:

- Perform routine maintenance (updates, disk cleanup).
- Back up and restore your Termux environment.
- Diagnose and fix the most common errors.
- Decide when a clean reinstall is the right answer.

## Requirements

- A working Termux installation — see
  [Installation](../03-installation/README.md).

## Routine maintenance

### Update regularly

```bash
pkg update && pkg upgrade    # refresh lists, then apply upgrades
```

Run this at least weekly. Skipping updates makes later upgrades riskier,
because too many packages change at once.

Two different things need updating:

| What | How |
|---|---|
| Packages inside Termux | `pkg update && pkg upgrade` |
| The Termux app itself | Install the newer APK from the **same source** you originally used — see [Installation](../03-installation/README.md#updating-termux) |

### Watch disk space

```bash
df -h ~          # free space in Termux storage
pkg autoclean    # drop outdated .deb files from the cache
pkg clean        # drop all cached .deb files
```

Uninstall software you no longer use with `pkg uninstall <package>`.

## Backing up Termux

Your data lives in `~` (Termux private storage). Back it up before
migrating, upgrading the app, or experimenting:

```bash
cd ~
tar -czf storage/shared/termux-backup-$(date +%Y-%m-%d).tar.gz \
  --exclude=./storage .
```

Notes:

- Writing the archive to `~/storage/shared` keeps it outside the
  private directory so it survives uninstalling the app (you must have
  run `termux-setup-storage` first).
- Excluding `./storage` avoids archiving the symlink farm (and anything
  huge it points at).
- Keep copies somewhere else too — phone storage alone is not a backup.

## Restoring

1. Reinstall Termux from the same source.
2. Run `termux-setup-storage`.
3. Extract the archive:

   ```bash
   cd "$HOME"
   tar -xzf storage/shared/termux-backup-<date>.tar.gz -C "$HOME"
   ```

4. Verify with `ls -la ~` and re-check your packages with
   `pkg list-installed`.

Your installed packages are **not** in `~` — after a reinstall they must
be installed again. A quick way to recreate them:

```bash
pkg list-installed > installed-packages.txt   # keep this file in your backup
```

Then reinstall from the list when needed.

## Troubleshooting

### Packages cannot be downloaded

```bash
termux-change-repo
pkg update
```

`Repository is under maintenance or down` means the mirror you hit is
unavailable — either wait or pick another mirror. Check your internet
connection and use only trusted, official mirrors.

### `Permission denied` for shared storage

Run:

```bash
termux-setup-storage
```

Then accept Android's permission prompt and check `~/storage/shared`. If
the prompt does not appear, clear the app's permission in Android
Settings and run the command again.

### An add-on will not install or update

Check that the add-on came from the same source as the main Termux app.
Do not mix F-Droid, GitHub, and other builds — signatures must match.

### A long-running process stops

Android manufacturers may restrict background activity. On Android 12+
you may see:

```text
[Process completed (signal 9) - press Enter]
```

This is Android killing a background/phantom process, not a shell crash.
Mitigations:

- Disable battery optimization for Termux (see
  [dontkillmyapp.com](https://dontkillmyapp.com/)).
- Keep the phone plugged in and the screen on for long jobs.
- Split heavy work into smaller steps.
- Consider `termux-wake-lock` for legitimate long-running tasks.

Background-process limits are described in
[Requirements and compatibility](../02-requirements-and-compatibility/README.md).

### A command is missing

Search the package repositories:

```bash
pkg search keyword
pkg install package-name
```

Some packages live in optional repositories
(`pkg install x11-repo`).

### The shell starts with errors after editing configuration

Bypass your startup files to get a clean shell:

```bash
bash --noprofile --norc
```

Then inspect `~/.bashrc` (or `~/.zshrc`) for the mistake, or restore it
from your backup. See [Customization](../14-customization/README.md).

### `dpkg` or `apt` reports broken packages

```bash
dpkg --configure -a
pkg upgrade
```

This finishes installations that were interrupted (for example by a
killed process) and re-applies pending upgrades.

### Disk full during an upgrade

Free space with `pkg clean` and `pkg autoclean`, remove unused packages,
then retry `pkg upgrade`. Do not interrupt an upgrade once it starts
writing.

## Start fresh

Before removing Termux, back up important files — uninstalling the app
can remove its private home directory. To reinstall:

1. Back up `~` as described above.
2. Uninstall **all** Termux apps and plugins from Android Settings.
3. Install the APK again from a single official source.
4. Restore your backup and reinstall your package list.

## Common errors

| Symptom | Fix |
|---|---|
| `Repository is under maintenance or down` | `termux-change-repo`, retry later |
| `hash sum mismatch` / `404` | `pkg update` again; change mirror if it persists |
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` | Mixed sources — uninstall all Termux apps first |
| `[Process completed (signal 9)]` | Android killed the process — battery settings, keep plugged in |
| `pkg: command not found` | Broken bootstrap — reinstall the app |
| `Permission denied` on `~/storage/shared` | Re-run `termux-setup-storage` |

## Security considerations

- Backups may contain keys and secrets — store them encrypted or in a
  trusted location, never in a public repository.
- Only install replacement APKs from official sources when repairing an
  installation.

## References

- [Backing up Termux (Termux Wiki)](https://wiki.termux.dev/wiki/Backing_up_Termux)
- [Package Management (Termux Wiki)](https://wiki.termux.dev/wiki/Package_Management)
- [termux-app issue #2366 — Android process killing](https://github.com/termux/termux-app/issues/2366)
- [dontkillmyapp.com](https://dontkillmyapp.com/)

---

[← Previous guide](../15-advanced-workflows/README.md) | [Back to contents](../README.md) | [Next guide →](../17-practical-projects/README.md)
