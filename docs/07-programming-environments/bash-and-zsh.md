# Bash and Zsh on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Bash is the shell you are already using in Termux, and Zsh is the common
alternative for interactive work (richer completion, plugins, themes).
This guide covers verifying the shell, configuring it, switching the
login shell with Termux's own `chsh`, and writing a small Bash script.

**Purpose and use cases:** shell automation, running other people's
scripts, day-to-day command-line work, and the foundation for every other
environment in this chapter.

## Objectives

- Verify which shell you are running and how to launch the other one.
- Edit shell configuration files safely.
- Change (and restore) the default login shell.
- Write, run and debug a small Bash script.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- Bash is already installed; Zsh is optional.

## Concepts

| Item | Bash | Zsh |
|---|---|---|
| Package | `bash` (essential, preinstalled) | `zsh` |
| User config | `~/.bashrc` | `~/.zshrc` |
| System config | `$PREFIX/etc/bash.bashrc`, `$PREFIX/etc/profile` | `$PREFIX/etc/zshrc`, `$PREFIX/etc/zprofile` |
| Homepage | <https://www.gnu.org/software/bash/> | <https://zsh.org/> |

Termux's `chsh` differs from the GNU/Linux one from `shadow`: it reads
shells from `$PREFIX/bin` and stores the choice in `~/.termux/shell`
instead of `/etc/passwd`.

## Procedure

### 1. Installation

```bash
pkg install bash    # already present; reinstalls/updates if missing
pkg install zsh     # optional alternative shell
```

### 2. Version verification

```bash
bash --version      # prints "GNU bash, version 5.x" (varies by release)
zsh --version       # prints "zsh 5.x" (varies by release)
echo $SHELL         # absolute path of your current login shell
```

### 3. Initial configuration

Try Zsh without committing to it:

```bash
zsh                 # start it; the prompt usually changes to "%"
exit                # return to Bash
```

Make Zsh the login shell (used for new sessions and SSH logins):

```bash
chsh -s zsh
```

Restore the default later with `chsh` (press Enter at the prompt for the
default value, or `chsh -s bash`).

Put shared settings in `~/.bashrc` (Bash) or `~/.zshrc` (Zsh):

```bash
alias ll='ls -la'
export EDITOR=nano
```

Reload with `source ~/.bashrc` (or `source ~/.zshrc`) instead of
restarting the session.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/shell-basics
cd ~/projects/shell-basics
nano backup-notes.sh
```

Paste this content:

```bash
#!/data/data/com.termux/files/usr/bin/bash
# backup-notes.sh - copy notes.txt with a timestamped name
set -euo pipefail

src="$HOME/notes.txt"
if [[ ! -f "$src" ]]; then
  echo "No notes file at $src" >&2
  exit 1
fi

stamp="$(date +%Y%m%d-%H%M%S)"
cp -v "$src" "$HOME/notes-$stamp.bak"
```

### 5. Running the practical example

```bash
chmod +x backup-notes.sh      # make it executable
echo "first line of notes" > ~/notes.txt
./backup-notes.sh             # runs the script, prints the copy operation
ls ~/notes-*.bak              # shows the timestamped backup
```

Test the error path too: `rm ~/notes.txt && ./backup-notes.sh` should
print `No notes file at ...` and exit non-zero.

## Verification

```bash
bash -n backup-notes.sh       # syntax check; no output means the script parses
./backup-notes.sh && echo OK  # runs it and confirms success
```

## Updating and removing the environment

```bash
pkg upgrade bash zsh     # update both to the current repository version
pkg uninstall zsh        # remove Zsh (switch back with chsh first!)
```

Never uninstall `bash` — it is an essential package and the default
login shell. If `~/.termux/shell` points at a shell you removed, Termux
falls back only if the file is gone; run `chsh` before uninstalling.

## Common errors

| Symptom | Fix |
|---|---|
| `chsh: The shell file ... is not an executable file` | Install the shell first (`pkg install zsh`) or give an absolute path under `$PREFIX/bin` |
| New shell does not appear after `chsh -s zsh` | Open a new Termux session; the setting applies to new sessions |
| `permission denied` when running `./script.sh` | `chmod +x script.sh`, or run it as `bash script.sh` |
| Script fails with `bad interpreter: ... no such file` | Use Termux's shebang `#!/data/data/com.termux/files/usr/bin/bash`, not `#!/bin/bash` |
| Config change has no effect | You edited the wrong file, or forgot `source ~/.bashrc` / `source ~/.zshrc` |
| `command not found` for a new package | Start a new session or `source ~/.bashrc` so `PATH` is refreshed |

## Troubleshooting

1. Confirm the shell: `echo $SHELL` and `ps -p $$ -o comm=`.
2. Run the script manually with `bash -x script.sh` to trace each command.
3. If an interactive session misbehaves, start clean:
   `env -i HOME="$HOME" TERM="$TERM" bash --noprofile --norc`.

## Known limitations on Android

- No `sudo`: every command runs as your Termux user, so shell-level
  privilege escalation does not exist.
- Background jobs are subject to Android's process killing (see the
  chapter overview): a long-running script may end with
  `[Process completed (signal 9) - press Enter]`.
- Desktop paths such as `/etc/profile` or `/bin/sh` do not exist; the
  equivalents are under `$PREFIX`.
- Terminal multiplexers and most CLI tooling work, but GUI-based
  terminal features (some desktop prompt themes expecting specific
  fonts/powerline glyphs) may render poorly without Termux:Styling.

## Security considerations

- Treat `~/.bashrc` and `~/.zshrc` as code: review pasted snippets
  before sourcing them.
- Do not download "install scripts" from unknown sites and pipe them into
  a shell.
- `history` may contain secrets (passwords typed on a command line); clear
  it with `history -c` if that matters on a shared device.

## References

- [Shells (Termux Wiki)](https://wiki.termux.dev/wiki/Shells)
- [termux-tools `chsh`](https://github.com/termux/termux-tools/blob/master/scripts/chsh.in)
- [Bash reference manual (GNU)](https://www.gnu.org/software/bash/manual/)
- [Zsh official site](https://zsh.org/)

---

[? Chapter overview](README.md)

