# 📜 13. Shell scripting

> [!NOTE]
> **⏱ 60-second summary:** You will learn practical Bash as it actually
> runs on Android: a Termux-specific shebang, strict mode, quoting,
> conditionals, functions, and debugging with `bash -n` and `bash -x`.
> You will also schedule scripts with `termux-job-scheduler` and fix the
> CRLF line endings Windows editors leave behind — the details that make
> the difference between a script that runs and one that fails silently.

## Overview

Shell scripts turn repeated commands into one reliable, re-runnable
program. On Android the details matter: Termux's
[shell](../glossary.md#shell) lives at a non-standard path, Windows
editors can poison files with line endings,
and there is no `sudo`. This chapter teaches practical Bash in Termux —
from a first executable file to debugging, error handling, and putting
jobs on a schedule with Termux's official scheduler.

## Objectives

After this chapter you will be able to:

- Write, chmod, and run a Bash script with the correct Termux shebang.
- Use variables, quoting, conditionals, loops, functions, and arguments.
- Control failures with exit codes, `set -euo pipefail`, and `$?`.
- Debug with `bash -n` and `set -x`.
- Schedule scripts with `termux-job-scheduler` (and know why classic
  `cron` needs extra care on Android).
- Recognize and fix CRLF line endings from Windows editors.

## Requirements

- Completed [Linux fundamentals](../05-linux-fundamentals/README.md).
- `pkg install nano` (or your preferred editor).
- Basic familiarity with working in `~`.

## Concepts

### What a script is

A script is a text file of commands, executed top to bottom by the
interpreter named in its **shebang** — the first line. In Termux that
line must be the real path, because `/bin/bash` does not exist on
Android:

```bash
#!/data/data/com.termux/files/usr/bin/bash
```

`$PREFIX/bin` is where Termux installs binaries, so the shebang above
is the Termux-correct one. `#!/usr/bin/env bash` also works because
Termux provides `/usr/bin/env`.

| ❌ Don't | ✅ Do |
|---|---|
| Start a script with `#!/bin/bash` | Start with `#!/data/data/com.termux/files/usr/bin/bash` — Android has no `/bin/bash` |

### Exit codes and strict mode

Every command exits with a status: `0` success, anything else failure.
`$?` holds the last status. `set -euo pipefail` aborts on the first
error (`-e`), on undefined variables (`-u`), and on failures inside
pipelines (`-o pipefail`) — the standard safety net for
non-interactive scripts.

## Procedure

### 1. Create and run your first script

```bash
mkdir -p ~/scripts                       # a home for your scripts
nano ~/scripts/hello.sh                  # create the file in the editor
```

Type this content (note the shebang):

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
echo "Hello from $(uname -n) in Termux"   # uname -n prints the device hostname
echo "Home is $HOME"
```

Then make it executable and run it:

```bash
chmod +x ~/scripts/hello.sh   # grant the execute bit
~/scripts/hello.sh            # run by path (./ needs ./ prefix)
bash ~/scripts/hello.sh       # or invoke bash explicitly, no chmod needed
```

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Add `echo "args: $#, first: ${1:-none}"` to the script, then run it
both as `bash ~/scripts/hello.sh one two` and, after `chmod +x`, as
`~/scripts/hello.sh one two`. Expect identical output both ways, and
`echo $?` to report `0` after each run.

</details>

### 2. Variables and quoting

```bash
name="world"            # no spaces around =
greeting="Hello, $name" # expand with $
echo "$greeting"        # double quotes: variables expand
echo '$greeting'        # single quotes: literal text
files=(a.txt b.txt)     # arrays (Bash)
echo "${files[0]}"      # first element
```

Rule of thumb: **always quote expansions** — `"$var"` — or spaces and
glob characters will be reinterpreted.

### 3. Conditionals and loops

```bash
if [ -f "$file" ]; then            # file exists test
  echo "$file exists"
elif [ ! -s "$file" ]; then        # empty file
  echo "$file is empty"
else
  echo "missing or unknown"
fi

[ "$count" -gt 5 ] && echo "more than five"   # numeric comparison

for f in *.txt; do                 # loop over matches
  echo "processing $f"
done

while read -r line; do             # loop over input lines
  echo "$line"
done < notes.txt
```

### 4. Functions, arguments, and input

```bash
greet() {                          # define
  local who="${1:-stranger}"       # $1 with a default
  echo "Hi, $who"
}
greet                              # call
greet "Termux"                     # call with argument

echo "Script name: $0"             # what was invoked
echo "Arg count:   $#"
echo "All args:    $@"
read -r -p "Continue? [y/n] " answer   # prompt for input
```

### 5. Debugging

```bash
bash -n ~/scripts/hello.sh    # syntax check only — does not execute
bash -x ~/scripts/hello.sh    # trace: print each command before running
```

Or put `set -x` near the top of the script (and `set +x` to stop).
Combine with `set -euo pipefail` while developing.

### 6. Scheduling: the Termux-native option

Android has no desktop-style cron daemon running by default. Termux's
official tool is **`termux-job-scheduler`**, which hooks into Android's
own JobScheduler:

```bash
pkg install termux-api                          # provides termux-job-scheduler
termux-job-scheduler --job-id 1 \               # unique id (re-using it replaces the job)
  --script ~/scripts/backup.sh \               # script to run
  --period-ms 86400000 \                       # every 24 h (milliseconds)
  --network any                                # network condition: any|unmetered|cellular|not_roaming|none
termux-job-scheduler --pending                 # list scheduled jobs
termux-job-scheduler --job-id 1 --cancel       # cancel one job
```

Notes that matter in practice:

- The **Termux:API app** must also be installed (same source as Termux —
  F-Droid with F-Droid), otherwise the command silently does nothing.
- Since Android N the minimum period is **900,000 ms (15 minutes)**.
- Jobs run under Android's rules: exact wall-clock times are not
  guaranteed, and battery/network constraints apply.

A classic cron daemon is available as the optional `cronie` package
(`pkg install cronie`, then `crontab -e` and `crond`). It only fires
while Termux is alive, so pair it with `termux-wake-lock` and
unrestricted battery settings — see
[Advanced workflows](../15-advanced-workflows/README.md). For most
readers, `termux-job-scheduler` is the more reliable choice.

### 7. Fix Windows line endings

Files edited on Windows often carry CRLF (`\r\n`) endings, which Bash
misreads as part of the command:

```bash
pkg install dos2unix        # converter
dos2unix ~/scripts/hello.sh # CRLF -> LF
# no dos2unix? sed works too:
sed -i 's/\r$//' ~/scripts/hello.sh
```

## Verification

```bash
bash -n ~/scripts/hello.sh && echo "syntax OK"   # parse check passes
head -n 1 ~/scripts/hello.sh                     # prints the Termux shebang
file ~/scripts/hello.sh                          # pkg install file — look for "ASCII text" without "CRLF"
~/scripts/hello.sh; echo "exit=$?"               # prints exit=0 on success
```

To confirm scheduling, run `termux-job-scheduler --pending` and check
that your job id is listed (requires the Termux:API app).

## Practical example

An organizer script that files downloads into folders by extension:

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

src="${1:-$HOME/storage/downloads}"     # default: the downloads link
[ -d "$src" ] || { echo "no such directory: $src" >&2; exit 1; }

mkdir -p "$src"/{images,docs,archives}

count=0
for f in "$src"/*; do
  [ -f "$f" ] || continue               # skip directories
  case "${f,,}" in                      # lowercase filename for matching
    *.jpg|*.png|*.webp) dest=images ;;
    *.pdf|*.txt|*.docx) dest=docs ;;
    *.zip|*.tar.gz|*.tgz) dest=archives ;;
    *) continue ;;                      # leave unknown types alone
  esac
  mv -n "$f" "$src/$dest/"              # -n: never overwrite
  echo "moved: $(basename "$f") -> $dest/"
  count=$((count + 1))
done
echo "organized $count file(s)"
```

Save as `~/scripts/organize.sh`, `chmod +x` it, then run
`~/scripts/organize.sh` (it defaults to `~/storage/downloads` — grant
storage permission first, see
[Storage and permissions](../12-storage-and-permissions/README.md)).
Schedule it with `termux-job-scheduler` once it behaves.

## Common errors

| Symptom | Cause and fix |
|---|---|
| `Permission denied` when running the script | Missing execute bit — `chmod +x script.sh`, or run `bash script.sh` |
| `$'\r': command not found` / weird trailing characters | CRLF line endings — `dos2unix script.sh` or `sed -i 's/\r$//' script.sh` |
| `bad interpreter: No such file or directory` | Shebang points at the wrong path — use `#!/data/data/com.termux/files/usr/bin/bash` |
| `command not found` inside a script | Command not installed, or `$PATH` missing `$PREFIX/bin` — `pkg install <tool>`; check `echo $PATH` |
| `unbound variable` after adding `set -u` | A variable was referenced before assignment — give it a default: `${var:-}` |
| `No such file or directory` for `$0` path with spaces | Quote every expansion: `"$file"` |
| Scheduled job never runs | Termux:API app missing or from a different source than Termux — install it from the same store; also check `--pending` |

## Troubleshooting

1. Syntax first: `bash -n script.sh`.
2. Then trace: `bash -x script.sh` — the failing line is usually the
   last one printed.
3. Read the exit code: `echo $?` right after the failure.
4. Test the script manually before scheduling it; a script that fails
   interactively will fail silently on a timer.
5. Scripts copied from Windows: run `dos2unix` **before** debugging
   anything else.

## Security considerations

- **Never pipe a downloaded script straight into a shell**
  (`curl … | sh`). Fetch it, read it, then run it.
- Quote all variable expansions to avoid word-splitting surprises that
  can turn one filename into three arguments.
- Validate input (`read -r`, pattern checks) before using it in paths
  or commands.
- Keep `set -euo pipefail` in scripts that do real work; silent
  failures are how backups quietly stop backing up.
- Do not embed passwords or tokens in scripts you sync to git — use
  [environment variables](../glossary.md#environment-variable) and keep
  them out of the repository.

> [!NOTE]
> These commands were verified against official Termux documentation,
> not tested on a physical Android device in this documentation build.

## References

- [Termux project](https://termux.dev/)
- [Termux Wiki](https://wiki.termux.dev/)
- [termux/termux-api (job scheduler source)](https://github.com/termux/termux-api)
- [termux/termux-packages](https://github.com/termux/termux-packages)

> [!WARNING]
> **❌ Common mistakes**
>
> - **Starting a script with `#!/bin/bash`** → use the full Termux path
>   `#!/data/data/com.termux/files/usr/bin/bash` — Android has no
>   `/bin/bash`, so the run fails with `bad interpreter`.
> - **Running `./script.sh` without `chmod +x`** → chmod it or call
>   `bash script.sh` — the execute bit is what makes direct runs work.
> - **Debugging a Windows-copied file first** → run `dos2unix` first —
>   CRLF endings make Bash misread every line.
> - **Scheduling a script you never ran by hand** → test it manually
>   first — timer jobs fail silently.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `#!/data/data/com.termux/files/usr/bin/bash` | Termux-correct shebang (`/bin/bash` does not exist) |
| `chmod +x script.sh` | Grant the execute bit so `./script.sh` runs |
| `bash script.sh` | Run a script explicitly, no `chmod` needed |
| `set -euo pipefail` | Strict mode: abort on error, unset var, pipe failure |
| `echo $?` | Show the exit status of the last command |
| `bash -n script.sh` | Syntax check without executing |
| `bash -x script.sh` | Trace each command as it runs |
| `read -r -p "Continue? [y/n] " answer` | Prompt for input without mangling backslashes |
| `dos2unix script.sh` | Convert Windows CRLF line endings to LF |
| `pkg install termux-api` | Install the API package providing `termux-job-scheduler` |
| `termux-job-scheduler --job-id 1 --script ~/scripts/backup.sh --period-ms 86400000 --network any` | Schedule a script every 24 h |
| `termux-job-scheduler --pending` | List scheduled jobs |

[← Previous guide](../12-storage-and-permissions/README.md) | [Back to contents](../README.md) | [Next guide →](../14-customization/README.md)
