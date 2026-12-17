# 7. Programming environments

## Python

```bash
pkg install python
python -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -c "print('Python is working')"
```

Leave the virtual environment with `deactivate`. Keep project dependencies in a `requirements.txt` file.

## Node.js

```bash
pkg install nodejs
node --version
npm --version
```

## Java

```bash
pkg install openjdk-17
java --version
```

The available Java package name can vary. If the command is unavailable, search the current repositories with `pkg search openjdk`.

## Editors

```bash
pkg install nano
nano notes.txt
```

You can install Vim as an alternative:

```bash
pkg install vim
```

## Keep projects organized

```bash
mkdir -p ~/projects
cd ~/projects
```

Use one directory per project and add a README, a `.gitignore`, and setup instructions to projects you share.

---

[← Previous guide](../06-package-management/README.md) | [Back to contents](../README.md) | [Next guide →](../08-git-and-github/README.md)
