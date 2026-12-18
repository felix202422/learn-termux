# Python on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Python is the most popular first language on Termux: it is scripted,
interpreted, and packages for heavy native libraries are prebuilt by the
Termux team. **Use cases:** automation scripts, data processing, web
backends, scraping, learning to program, and glue code between CLI tools.

## Objectives

- Install Python and confirm the interpreter and `pip` work.
- Create an isolated virtual environment per project.
- Run a small script that reads and writes a file.
- Update or remove Python without breaking other projects.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- For packages with C extensions: `pkg install build-essential` (or at
  least `clang`, `make` and `pkg-config`).

## Concepts

- The Termux package `python` provides Python 3 **and** `pip`.
- A **virtual environment** (`venv`) keeps each project's modules
  separate — important because Termux is a rolling release with a single
  system Python.
- Some common modules are packaged by Termux instead of being compiled by
  `pip` (for example `python-numpy`, `matplotlib`,
  `python-cryptography`); search first with `pkg search python-`.

## Procedure

### 1. Installation

```bash
pkg install python
```

Optional extras:

```bash
pkg install python-numpy     # prebuilt NumPy (faster than pip compiling it)
pkg install build-essential  # toolchain for pip packages with C extensions
```

### 2. Version verification

```bash
python --version    # prints "Python 3.x.y" (varies by Termux release)
python -m pip --version   # prints the pip module path under $PREFIX
```

### 3. Initial configuration

Use a virtual environment for every project (this is the example from the
chapter overview):

```bash
pkg install python
python -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -c "print('Python is working')"
```

Leave the virtual environment with `deactivate`. Keep project dependencies
in a `requirements.txt` file:

```bash
python -m pip freeze > requirements.txt
python -m pip install -r requirements.txt
```

Tip: `pkg install python-pip` also exists if you ever need `pip` as a
separate package; normally `python -m pip` is enough.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/wordcount
cd ~/projects/wordcount
python -m venv .venv
source .venv/bin/activate
nano wordcount.py
```

```python
#!/usr/bin/env python3
"""Count word frequencies in a text file."""
import sys
from collections import Counter
from pathlib import Path


def main() -> None:
    if len(sys.argv) != 2:
        print(f"usage: {sys.argv[0]} FILE", file=sys.stderr)
        raise SystemExit(2)
    text = Path(sys.argv[1]).read_text(encoding="utf-8").lower()
    words = [w.strip(".,!?;:\"'()") for w in text.split()]
    for word, count in Counter(words).most_common(10):
        print(f"{count:>5}  {word}")


if __name__ == "__main__":
    main()
```

### 5. Running the practical example

```bash
echo "termux is a terminal. terminal on android." > sample.txt
python wordcount.py sample.txt
```

The script prints the ten most frequent words with their counts (exact
output depends on your sample file).

## Updating and removing the environment

```bash
pkg upgrade python              # upgrade the interpreter and pip together
python -m pip install -U pip    # refresh pip inside a venv
pkg uninstall python            # remove Python (venvs stop working)
```

> The Termux Wiki warns that upgrading a **major/minor** Python version
> makes already-installed modules unusable — recreate each project's
> virtual environment and re-run `pip install -r requirements.txt` after
> such an upgrade. Back up `~` (and `$PREFIX` if you rely on specific
> versions) before `pkg upgrade`.

## Common errors

| Symptom | Fix |
|---|---|
| `pip: command not found` | Use `python -m pip`, or `pkg install python` |
| `ModuleNotFoundError` inside a venv | Activate the venv (`source .venv/bin/activate`) or `pip install -r requirements.txt` |
| `error: command 'clang: not found` while pip compiles | `pkg install build-essential` (or `clang make pkg-config`) |
| `No matching distribution` for a package | It may not support Android/Bionic; check `pkg search <name>` for a Termux build |
| Modules broken after `pkg upgrade` | Python major/minor changed — recreate the venv and reinstall requirements |
| `Permission denied` on `./script.py` | `chmod +x script.py`, or run `python script.py` |

## Troubleshooting

1. `python -c "import sys; print(sys.executable)"` — confirm you are
   using the intended interpreter (venv or system).
2. `python -m pip list` — see what is installed in the current
   environment.
3. Reproduce with `python -v` for import-level detail, or install
   `pkg install strace`-style diagnostics only if you know you need them.

## Known limitations on Android

- No root/`sudo`: `pip install` targets `$PREFIX` or your venv, never
  system directories outside the sandbox.
- GUI stacks are absent: Tkinter is split out of the `python` package
  (search `pkg search tk` for the current package name), and tools
  needing a display will not run in the plain terminal.
- Long `pip` builds of C extensions can be killed by Android's background
  process policy (`[Process completed (signal 9) - press Enter]`) — keep
  Termux foregrounded or run `termux-wake-lock`.
- Prebuilt Termux packages exist for some heavy libraries; prefer them
  over slow on-device compiles.
- Python itself runs natively and at full speed on Android — this is one
  of the best-supported environments on Termux.

## Security considerations

- Install packages from PyPI only when you trust them; they execute code
  at install time as your Termux user.
- Prefer `python -m pip` inside a venv so project code cannot silently
  overwrite global modules.
- Do not run downloaded scripts without reading them.

## References

- [Python (Termux Wiki)](https://wiki.termux.dev/wiki/Python)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [Python documentation](https://docs.python.org/3/)

---

[? Chapter overview](README.md)

