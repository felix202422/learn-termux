# 4. Initial configuration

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

---

[← Previous guide](../03-installation/README.md) | [Back to contents](../README.md) | [Next guide →](../05-linux-fundamentals/README.md)
