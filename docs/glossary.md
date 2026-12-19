# Glossary

Plain-language definitions for terms used across this guide. Each
chapter links here the first time a term appears.

### $HOME and $PREFIX

`$HOME` is your personal directory, `/data/data/com.termux/files/home`
(usually written `~`). `$PREFIX` is where Termux installs programs,
`/data/data/com.termux/files/usr` — it plays the role that `/usr` plays
on a normal Linux computer. See
[Linux fundamentals](05-linux-fundamentals/README.md).

### Android architecture (arm64, arm, x86_64)

The CPU design of your phone. Most phones use **arm64** (also called
arm64-v8a or aarch64). Termux builds are published per architecture,
which is why you must download the right APK — see
[Requirements and compatibility](02-requirements-and-compatibility/README.md).

### daemon and background services

A program that runs quietly in the background instead of in your
terminal window — for example a database server. In Termux, daemons
stop when Termux is closed unless you keep them alive; see
[Advanced workflows](15-advanced-workflows/README.md).

### environment variable

A named value your shell keeps, such as `$HOME` or `$PATH`. You read
one with `echo $NAME` and set one with `NAME=value`. See
[Initial configuration](04-initial-configuration/README.md).

### F-Droid and GitHub releases

The two trusted places to download the Termux app: the F-Droid store
and the official GitHub releases page. The Play Store and APKMirror
copies are outdated — see [Installation](03-installation/README.md).

### package manager (pkg and apt)

The tool that downloads and installs software. In Termux you normally
use `pkg`; `apt` is the underlying system it wraps. Never use `sudo`
with it — see [Package management](06-package-management/README.md).

### package repository (repo)

A server that hosts installable packages plus the small files that
describe them (the "sources"). Termux has mirrors you can switch with
`termux-change-repo` — see
[Package management](06-package-management/README.md).

### PATH

A list of directories your shell searches when you type a command. If
a program is "not in your PATH", the shell cannot find it even though
it is installed — see
[Linux fundamentals](05-linux-fundamentals/README.md).

### permissions

Who may read, write, or execute a file, shown as `rwx` letters in
`ls -l`. Termux has no `sudo`; you are always "your own admin" inside
the sandbox — see [Linux fundamentals](05-linux-fundamentals/README.md).

### root

Full administrator access to the whole phone. Termux does **not**
require root and this guide does not use it — see
[Requirements and compatibility](02-requirements-and-compatibility/README.md).

### shell

The program that reads your commands and runs them — in Termux the
default is Bash. Everything you type in the terminal goes through the
shell — see [Linux fundamentals](05-linux-fundamentals/README.md).

### signal-9 and phantom processes

Android sends "signal 9" (SIGKILL) to background processes it considers
too aggressive — a common cause of Termux jobs dying on Android 12+.
The fix is a wake lock and battery settings; see
[Maintenance and troubleshooting](16-maintenance-and-troubleshooting/README.md).

### SSH key pair (public and private)

Two matching files made by `ssh-keygen`: the **private** key
(`~/.ssh/id_ed25519`) signs you in and must never leave your device,
while the **public** key (`.pub`) is safe to paste into services like
GitHub — see [Git and GitHub](08-git-and-github/README.md).

### sshd

The background service that lets you log in to Termux over the network
with SSH. It listens on port **8022** (not 22) inside Termux — see
[Advanced workflows](15-advanced-workflows/README.md).

### storage access (termux-setup-storage)

The one-time command that asks Android for permission to reach your
shared files and creates the `~/storage/` shortcuts — see
[Storage and permissions](12-storage-and-permissions/README.md).

### symlink

A shortcut file that points to another location. The folders in
`~/storage/` are symlinks into Android's shared storage — see
[Storage and permissions](12-storage-and-permissions/README.md).

### tmux

A "terminal multiplexer": it keeps sessions running even if you close
the window, so long jobs survive — see
[Advanced workflows](15-advanced-workflows/README.md).

---

[← Documentation index](README.md)
