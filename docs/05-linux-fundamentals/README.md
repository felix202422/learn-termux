# 🐧 5. Linux fundamentals

> [!NOTE]
> **⏱ 60-second summary:** This chapter teaches the command-line
> fundamentals you will reuse in every later chapter — finding your way
> around the filesystem, creating and manipulating files, and combining
> commands with pipes. You learn to check where you are with `pwd` and
> `ls`, delete things safely, and find help when you forget a command.
> These basics make every later chapter, from package installs to
> scripting, feel natural.

## Overview

The command line is the core skill this guide builds on. This chapter
covers the commands you will use in every later chapter: navigating the
filesystem, creating and manipulating files, and getting help.

## Objectives

After this chapter you will be able to:

- Navigate the Termux filesystem confidently.
- Create, copy, move, and delete files safely.
- Chain commands with pipes and redirection.
- Find help when you forget a command.

## Requirements

- Completed [Initial configuration](../04-initial-configuration/README.md).

## Essential commands

| Command | Purpose |
|---|---|
| `pwd` | Show the current directory |
| `ls` | List files (`ls -la` includes hidden files with details) |
| `cd folder` | Enter a directory (`cd ..` goes up) |
| `mkdir folder` | Create a directory |
| `touch file.txt` | Create an empty file |
| `cp source destination` | Copy a file (`cp -r` for directories) |
| `mv old new` | Move or rename a file |
| `rm file` | Delete a file |
| `cat file` | Print a file |
| `less file` | Read a long file (press `q` to quit) |
| `head` / `tail` | Show the first/last lines of a file |
| `grep pattern file` | Search inside files |
| `find . -name "*.txt"` | Find files by name |
| `clear` | Clear the terminal |
| `history` | Show commands you have run |
| `exit` | Close the shell |

## Files, permissions, and ownership

Every file has [permissions](../glossary.md#permissions) for you (the
owner), your group, and others:

```bash
ls -l hello.txt     # -rw-r--r-- means: owner reads/writes, others read
chmod +x script.sh  # make a script executable
chmod 600 secret.key  # owner-only read/write
```

Inside Termux you are always your own user — there is no `sudo` and no
[root](../glossary.md#root). Permissions still matter for scripts you
share and for files created on shared storage.

## Pipes and redirection

Commands become powerful when combined:

```bash
pkg list-installed | head -20        # pipe output into another command
pkg list-installed | grep python     # filter the output
ls > files.txt                       # overwrite a file with output
ls >> files.txt                      # append instead
cat files.txt | sort | uniq          # chain filters
```

- `|` sends output to the next command.
- `>` writes output to a file (overwrites).
- `>>` appends to a file.

## Safe file workflow

```bash
mkdir -p ~/projects/demo
cd ~/projects/demo
printf 'Hello from Termux\n' > hello.txt
cat hello.txt
```

Be careful with `rm -r` and commands copied from the internet. Read a
command before running it, especially when it uses `rm`, downloads, or
executes content from a URL. There is no trash can in the shell —
deleted files are gone.

## Help

```bash
command --help
man command
```

Some packages may not include manual pages by default. The `--help`
option is usually the fastest first step. For package-level help, see
[Package management](../06-package-management/README.md).

## Verification

You should be able to complete this without hints:

```bash
cd ~ && mkdir -p projects/demo && cd projects/demo
printf 'note\n' > note.txt
grep note note.txt
cp note.txt note-copy.txt && ls
rm note-copy.txt
```

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Run the block above, then check your work:

```bash
pwd
ls -la
```

`pwd` should name the `projects/demo` directory you just created, and
`ls -la` should list `note.txt` before you remove the copy — if either
comes back empty or wrong, you are in a different directory than you
think.

</details>

## Common errors

| Symptom | Cause |
|---|---|
| `No such file or directory` | Typo in the path, or wrong directory — check with `pwd` and `ls` |
| `Permission denied` | File lacks execute/read permission — check `ls -l` and `chmod` |
| `command not found` | Program not installed — [`pkg search`](../glossary.md#package-manager-pkg-and-apt) and `pkg install` |

## Troubleshooting

Lost in the filesystem? `pwd` shows where you are; `cd ~` returns home.
`history | tail -20` shows your recent commands if you need to retrace
your steps.

| ❌ Don't | ✅ Do |
|---|---|
| Type a long path from memory until it stops erroring | Run `pwd`, then `ls`, to see where you actually are |
| `rm -r` a directory you half-remember | List it with `ls` first, then delete the exact path |
| Pipe a freshly downloaded script straight into a shell | Read and save it first — you cannot undo what it executes |

## Security considerations

- Read every command before pressing Enter, especially ones found
  online.
- Never pipe a downloaded script directly into a shell.
- Keep private files private: check permissions with `ls -l` before
  sharing a directory.

## Practical example

Build a small directory tree and summarize it:

```bash
mkdir -p ~/projects/demo/{src,docs}
printf 'print("hi")\n' > ~/projects/demo/src/main.py
printf '# My project\n' > ~/projects/demo/docs/README.md
find ~/projects/demo -type f
cat ~/projects/demo/docs/README.md
```

## References

- [Differences from Linux (Termux Wiki)](https://wiki.termux.dev/wiki/Differences_from_Linux)
- [GNU coreutils manual](https://www.gnu.org/software/coreutils/manual/)

> [!WARNING]
> **❌ Common mistakes**
>
> - **Guessing where you are** → run `pwd` and `ls` first — paths are
>   easy to get wrong in a tree you do not know yet.
> - **Running `rm -r` on a half-remembered path** → list the directory
>   first — there is no trash can in the shell.
> - **Copying a command from the internet without reading it** → read
>   and adjust it first, especially anything using `rm`, `curl` or a
>   pipe into `sh`.
> - **Reaching for `sudo` after `Permission denied`** → fix the file
>   with `chmod` instead — Termux has no `sudo`.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `pwd` | Show the current directory |
| `ls -la` | List files, including hidden ones, with details |
| `cd folder` | Enter a directory (`cd ..` goes up, `cd ~` goes home) |
| `mkdir -p ~/projects/demo` | Create a directory and any missing parents |
| `touch file.txt` | Create an empty file |
| `cp source destination` | Copy a file (`cp -r` for directories) |
| `grep pattern file` | Search inside files |
| `find . -name "*.txt"` | Find files by name |
| `history \| tail -20` | Show your 20 most recent commands |
| `ls > files.txt` | Save command output to a file |

[← Previous guide](../04-initial-configuration/README.md) | [Back to contents](../README.md) | [Next guide →](../06-package-management/README.md)
