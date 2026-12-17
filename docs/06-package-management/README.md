# 6. Package management

## Overview

Termux installs software with `pkg`, a friendly wrapper around Debian's
`apt`. This chapter explains every common operation, how repositories and
mirrors work, and how to fix the errors you will actually encounter.

## Objectives

After this chapter you will be able to:

- Update, install, remove, search, and inspect packages confidently.
- Explain the difference between `pkg update` and `pkg upgrade`.
- Switch mirrors when downloads fail.
- Diagnose dependency problems and locate installed files.

## Requirements

- Completed [Initial configuration](../04-initial-configuration/README.md).
- A working network connection.

## Concepts

### `pkg` versus `apt`

`pkg` is Termux's recommended entry point. It:

- runs `apt update` automatically when package lists are stale;
- handles mirror load-balancing;
- provides short aliases (`pkg in`, `pkg up`, `pkg se`).

Use `apt` directly only for options `pkg` does not expose (for example
`apt purge` or `apt-mark hold`). Use `dpkg` for low-level work with local
`.deb` files.

> **Termux repositories are not Debian repositories.** Never add Ubuntu
> or Debian sources or install arbitrary `.deb` files from other
> distributions — Termux packages are compiled for Android's Bionic
> libc and will not work otherwise.

### Update versus upgrade

| Command | What it does |
|---|---|
| `pkg update` | Refreshes the *list* of available packages and versions |
| `pkg upgrade` | Installs the *new versions* of already-installed packages |

Run both before installing anything new:

```bash
pkg update && pkg upgrade
```

## Commands

### Update and upgrade

```bash
pkg update      # refresh package lists
pkg upgrade    # apply available upgrades
```

`pkg upgrade` may prompt `Y/n` — press Enter to accept.

### Installing packages

```bash
pkg install git python nano
```

Multiple package names can be given in one command. `pkg` refreshes
stale lists automatically before installing.

### Removing packages

```bash
pkg uninstall git          # remove a package, keep its config files
apt purge git             # remove a package including config files
apt autoremove            # remove orphaned dependencies
```

### Searching and inspecting

```bash
pkg search keyword         # search package names and descriptions
pkg show python            # metadata: version, size, dependencies
pkg list-all               # every available package (long output)
pkg list-installed         # packages installed on this device
pkg files python           # which files a package installed
```

### Repairing

```bash
pkg reinstall python       # reinstall a single package at its latest version
dpkg --configure -a        # finish interrupted installations
```

### Freeing space

```bash
pkg autoclean      # drop outdated .deb files from the cache
pkg clean          # drop all cached .deb files
```

## Repositories and mirrors

Termux keeps its packages on several repositories. The main repository
is enabled by default; optional ones add packages:

```bash
pkg install x11-repo     # graphical/X11 packages
pkg install root-repo    # root-only tools (requires a rooted device)
```

If downloads fail or are very slow, change the mirror:

```bash
termux-change-repo
```

Select a mirror with the arrow keys and press Enter, then retry
`pkg update`. Keep the default selection if downloads already work —
Termux switches mirrors automatically to balance load.

## Understanding installation paths

Everything installs under `$PREFIX` (`/data/data/com.termux/files/usr`):

| Path | Contents |
|---|---|
| `$PREFIX/bin` | Executables on your `PATH` |
| `$PREFIX/lib` | Shared libraries |
| `$PREFIX/etc` | Configuration files |
| `~/../usr/var/lib/dpkg` | Package database used by `dpkg` |

To see where a command comes from:

```bash
which python          # → $PREFIX/bin/python
pkg files python      # full file list installed by the package
```

## Verification

```bash
pkg list-installed | head
dpkg -s git            # status line shows: Status: install ok installed
```

## Practical example

Install, verify, and remove a small package:

```bash
pkg search tree
pkg install tree
tree --version
tree ~
pkg uninstall tree
```

`tree` prints your directory structure as a graph — useful while
learning file navigation.

## Common errors

| Error | Meaning and fix |
|---|---|
| `Repository is under maintenance or down` | Mirror maintenance — wait and retry, or run `termux-change-repo` |
| `404 Not Found` / `Hash Sum mismatch` | Interrupted or stale download — run `pkg update` again; if it persists, `termux-change-repo` |
| `Unable to locate package` | Typo or package not in the repos — try `pkg search <keyword>`; some tools live in the x11 or root repositories |
| `Depends: ... broken` / `unmet dependencies` | Interrupted install — run `dpkg --configure -a` then `pkg upgrade` |
| `held broken packages` | A package is pinned — inspect with `apt-mark showhold` and release with `apt-mark unhold <package>` |
| `Permission denied` while installing | Do not run `pkg` as root; Termux restricts apt under root to protect Android's `/data` |

## Troubleshooting

1. **Start clean:** `pkg update && pkg upgrade`.
2. **Still failing:** `termux-change-repo`, then retry.
3. **Broken state:** `dpkg --configure -a && pkg upgrade`.
4. **Nuclear option:** reinstall Termux from
   [Installation](../03-installation/README.md) after backing up `~`.

## Security considerations

- Install packages only from Termux's own repositories or official
  add-on repos — third-party `.deb` files can run arbitrary code as
  your Termux user.
- Review what a package will install with `pkg show <package>` when
  unsure.
- Keep the system upgraded; updates often include security fixes.

## References

- [Package Management (Termux Wiki)](https://wiki.termux.dev/wiki/Package_Management)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [Package Management (termux-packages wiki)](https://github.com/termux/termux-packages/wiki/Package-Management)

---

[← Previous guide](../05-linux-fundamentals/README.md) | [Back to contents](../README.md) | [Next guide →](../07-programming-environments/README.md)
