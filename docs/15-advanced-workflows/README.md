# 🚀 15. Advanced workflows

> [!NOTE]
> **⏱ 60-second summary:** This chapter combines everything learned so
> far into durable workflows — SSH into your phone, keep jobs alive
> against Android's process killer, schedule recurring work, run a full
> clone→edit→test→push loop in `tmux`, and back up with `rsync`. These
> are the techniques that make Termux usable for real, ongoing work.

## Overview

This chapter composes everything learned so far into workflows that
survive real use: SSH access to your phone from your own computer,
keeping long work alive against Android's aggressive process
management, scheduling with `termux-job-scheduler`, a full
clone→edit→test→push loop, `tmux` sessions, and `rsync` backups with
logging.

## Objectives

After this chapter you will be able to:

- Run `sshd` in Termux and log in from your own computer with keys.
- Keep jobs alive with `termux-wake-lock` and battery settings — and
  understand when Android kills them anyway.
- Schedule recurring work with `termux-job-scheduler`.
- Run a complete development workflow inside Termux using `tmux`.
- Build an incremental `rsync` backup with logging and error handling.
- Recognize Android 12+ phantom-process killing and its symptoms.

## Requirements

- Completed [Shell scripting](../13-shell-scripting/README.md),
  [Storage and permissions](../12-storage-and-permissions/README.md),
  and [Customization](../14-customization/README.md).
- Both devices on the same trusted network (for SSH);
  `pkg install git openssh tmux rsync curl wget`.

## Concepts

### The pipeline at a glance

Each workflow below composes tools from earlier chapters:

| Step | Tool | From chapter |
|---|---|---|
| Get code | `git clone` | 08 — Git and GitHub |
| Edit | `nano` (or vim) | 05 — Linux fundamentals |
| Run checks | `bash tests.sh`, `python -m pytest` | 07 — Programming environments |
| Persist the session | `tmux` | this chapter |
| Ship | `git push` | 08 |
| Back up the result | `rsync` + `tar` | this chapter |
| Keep it running | `termux-wake-lock`, `termux-job-scheduler` | this chapter |
| Reach it remotely | `sshd` | this chapter |

### Android process reality

Termux has **no [root](../glossary.md#root) and no `sudo`**. Long-running work fights two
Android behaviors: **Doze/battery optimization**, which pauses or
starves background processes, and **phantom process killing (Android
12+)**, which reaps background children — you will see
`[Process completed (signal 9) - press Enter]`; signal 9 is `SIGKILL`.
Mitigations: keep Termux's notification visible, set battery usage to
*Unrestricted*, hold a wake lock for critical jobs, and prefer
`tmux`/`termux-job-scheduler` over forgotten background shells.

## Procedure

### 1. SSH into your phone from your own computer

```bash
# On the phone (Termux)
pkg install openssh              # provides both the ssh client and sshd
passwd                           # set a login password (none exists by default)
ssh-keygen -t ed25519            # optional: key for passwordless logins
sshd                             # start the daemon (listens on port 8022)
```

Android does not let regular apps bind port 22, so Termux's `sshd` uses
**8022**. On your computer (same Wi-Fi):

```bash
ssh -p 8022 u0_a123@192.168.1.20    # username = `whoami` in Termux; IP = `ip addr`
```

For key authentication, install your PC's public key once:

```bash
cat ~/.ssh/id_ed25519.pub | ssh -p 8022 u0_a123@192.168.1.20 \
  "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 700 ~/.ssh && chmod 600 ~/.ssh/authorized_keys"
```

Binding and exposure notes:

- `sshd` binds your LAN address — reachable by anything on that Wi-Fi.
  Use trusted networks only; Termux has no firewall to configure.
- Carriers put phones behind NAT: the phone is **not** reachable from
  the public internet without deliberate port-forwarding (not
  recommended here).
- `sshd` stops when Termux is killed — restart it, add it to
  `~/.profile`, or enable `termux-services`
  (`pkg install termux-services && sv-enable sshd`).

### 2. Keep long-running work alive

```bash
termux-wake-lock        # prevent the CPU from sleeping (from termux-tools)
termux-wake-unlock      # release it — it costs battery, so unlock when done
```

Also set Settings → Apps → Termux → Battery → **Unrestricted**. With a
wake lock held, background processes survive even with no terminal
session open.

### 3. Schedule recurring jobs (the official way)

```bash
pkg install termux-api                       # CLI half of Termux:API
termux-job-scheduler --job-id 7 \
  --script ~/scripts/nightly.sh \
  --period-ms 86400000 \
  --network unmetered \
  --persisted true                           # survives reboot
termux-job-scheduler --pending               # list jobs
termux-job-scheduler --job-id 7 --cancel     # cancel one
```

Verified limits (from the tool's own `--help`): the **Termux:API app**
must be installed from the same source as Termux or the command
silently does nothing; the minimum period on Android N+ is **900,000 ms
(15 minutes)** and exact clock times are not guaranteed — use intervals
and constraints. Classic cron syntax exists via the optional `cronie`
package (`pkg install cronie`, `crontab -e`, `crond`) but needs Termux
kept alive — pair it with a wake lock.

### 4. Development workflow: clone → edit → test → push

```bash
pkg install git nano tmux python             # the toolkit
tmux new -s dev                              # named session (see section 5)
git clone git@github.com:you/project.git     # get the code
cd project
nano main.py                                 # edit; Ctrl+O save, Ctrl+X exit
python -m pytest -q                          # run tests (or bash tests.sh, make check…)
git add -A && git commit -m "Fix edge case"  # stage and commit
git push                                     # ship it
```

If Termux dies mid-task, `tmux` keeps the work: reopen Termux and
`tmux attach -t dev`.

### 5. tmux for session persistence

```bash
pkg install tmux             # terminal multiplexer
tmux new -s work             # create session "work"
# ... run long jobs, then Ctrl+B then D to detach — jobs keep running
tmux ls                      # list sessions
tmux attach -t work          # re-attach
```

Detached `tmux` workloads survive switching apps; they do **not**
survive Android killing Termux — combine with section 2.

### 6. rsync backups with logging and error handling

```bash
pkg install rsync
mkdir -p ~/backups ~/logs
```

A robust backup script — strict mode, timestamped log, and exclusion
of shared-storage symlinks:

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
log="$HOME/logs/backup-$(date +%F).log"
trap 'echo "[FAIL] line $LINENO at $(date -Is)" >> "$log"' ERR   # record failures

rsync -avh --delete \
  --exclude 'storage/' \
  --exclude 'backups/' \
  --exclude '.cache/' \
  "$HOME/" "$HOME/backups/home/" 2>&1 | tee -a "$log"

echo "[done] $(date -Is)" | tee -a "$log"
```

`tee -a` writes output to the screen **and** the log; `pipefail`
catches `rsync` failures hidden behind `tee`. Schedule it with
`termux-job-scheduler` (section 3). Keep logs in `~/logs/` (not
`~/storage/`) so they stay private, and rotate old ones with
`find ~/logs -mtime +30 -delete`. A second copy can go to `~/storage/`
— but shared storage is visible to other apps, so keep sensitive data
out of it ([Storage and permissions](../12-storage-and-permissions/README.md)).

A backup only helps if it reaches another device — this is the cycle
the script above fits into:

```mermaid
flowchart LR
    H["$HOME<br/>your files"] -->|"tar or rsync"| A["Backup archive"]
    A -->|"copy off the phone"| B["SD card, PC, or cloud"]
    B -->|"restore"| C["Fresh Termux install"]
    C -->|"extract into ~"| H
```

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Run the backup script once, then check both the files and the log:

```bash
bash ~/scripts/backup.sh
ls -l ~/backups/home
tail -5 ~/logs/backup-$(date +%F).log
```

You should see a populated copy of your home directory under
`~/backups/home/`, and the log should end with a `[done]` timestamp —
if it ends with a `[FAIL]` line instead, the trap recorded the failing
line number to start debugging from.

</details>

## Verification

```bash
ss -tln | grep 8022           # sshd is listening (or: pgrep -a sshd)
termux-wake-lock && termux-wake-unlock    # both commands exist (termux-tools)
tmux -V && rsync --version                # both tools installed
termux-job-scheduler --pending            # scheduled jobs (needs Termux:API app)
ls -l ~/logs/                 # logs are being written
```

After a `tmux` test: detach with `Ctrl+B d`, then `tmux ls` must still
list the session.

## Practical example

One combined workflow — a resilient nightly check:

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
log="$HOME/logs/nightly.log"
trap 'echo "[FAIL] line $LINENO" >> "$log"' ERR

echo "[start] $(date -Is)" >> "$log"
curl -fsS -o /dev/null https://example.com \
  && echo "[ok] site reachable" >> "$log" \
  || echo "[warn] site check failed" >> "$log"
rsync -a --delete --exclude storage/ --exclude backups/ "$HOME/" "$HOME/backups/home/" >> "$log" 2>&1
echo "[done] $(date -Is)" >> "$log"
```

Schedule it, then SSH in from your PC (`ssh -p 8022 …`) to inspect
`~/logs/nightly.log` and confirm the job in
`termux-job-scheduler --pending`:

```bash
termux-job-scheduler --job-id 3 --script ~/scripts/nightly.sh \
  --period-ms 86400000 --network unmetered --persisted true
```

## Common errors

| Symptom | Cause and fix |
|---|---|
| `[Process completed (signal 9) - press Enter]` | Android killed the process (Doze or the Android 12+ phantom-process killer) — use `termux-wake-lock`, set Battery to Unrestricted, run work inside `tmux` |
| SSH from PC hangs | Wrong port (8022), phone asleep, or different network — check `ss -tln`, same Wi-Fi; first `sshd` start may need `ssh-keygen -A` |
| `termux-job-scheduler` returns instantly, nothing runs | Termux:API **app** missing or from a different source than Termux — install it from the same store; also note Android's 15-minute minimum period (`--period-ms`) |
| `rsync: … Permission denied` on the target | Target is in `~/storage` without permission, or a symlink loop — run `termux-setup-storage` |

## Troubleshooting

1. **Background-related:** confirm `termux-wake-lock` is held and
   Battery = Unrestricted before debugging the script itself.
2. **SSH:** test locally with `ssh -p 8022 $(whoami)@127.0.0.1` to
   separate network problems from sshd problems.
3. **Scheduled jobs:** run the script manually first — only schedule
   what already works interactively. Killed processes: `htop`
   (`pkg install htop`) shows what is running; frequent `signal 9`
   means Android power management, not your code. Install problems:
   `pkg update`, then `termux-change-repo`.

## Security considerations

- `sshd` on an open Wi-Fi is exposed to that network — use key
  authentication and never port-forward the phone to the public
  internet casually.
- Never store private keys or tokens in `~/backups` or anything under
  `~/storage`; encrypt sensitive archives before they leave `~`.
- Wake locks drain battery — always `termux-wake-unlock` when done,
  and review scheduled scripts before trusting them: they run
  unattended with your full Termux permissions. Keep `pkg upgrade`
  current so long-lived daemons get security fixes.

> [!NOTE]
> These commands were verified against official Termux documentation,
> not tested on a physical Android device in this documentation build.

## References

- [Termux project](https://termux.dev/)
- [Termux Wiki](https://wiki.termux.dev/)
- [termux/termux-tools (`termux-wake-lock`)](https://github.com/termux/termux-tools)
- [termux/termux-api (`termux-job-scheduler`)](https://github.com/termux/termux-api)
- [termux/termux-services](https://github.com/termux/termux-services)
- [tmux wiki](https://github.com/tmux/tmux/wiki)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Leaving long jobs in a plain background shell** → run them inside `tmux` while holding `termux-wake-lock` — Android's Doze and phantom-process killer reap forgotten processes.
> - **Scheduling a script you have never run by hand** → test it interactively first — a broken script just fails silently on every period.
> - **Installing the Termux:API app from a different store than Termux** → install both from the same source — otherwise `termux-job-scheduler` silently does nothing.
> - **Keeping the only backup in `~/storage`** → copy archives off the phone — shared storage is visible to other apps and dies with the device.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `termux-wake-lock` | keep the CPU awake while long jobs run |
| `termux-wake-unlock` | release the wake lock (costs battery otherwise) |
| `sshd` | start Termux's SSH server (port 8022) |
| `ssh -p 8022 user@192.168.1.20` | log into the phone from your computer |
| `tmux new -s dev` | create a named `tmux` session |
| `tmux ls` | list running sessions |
| `tmux attach -t dev` | re-attach to a session |
| `termux-job-scheduler --pending` | list scheduled jobs |
| `termux-job-scheduler --job-id 7 --cancel` | cancel one scheduled job |
| `rsync -avh --delete ...` | run an incremental home-directory backup |

[← Previous guide](../14-customization/README.md) | [Back to contents](../README.md) | [Next guide →](../16-maintenance-and-troubleshooting/README.md)
