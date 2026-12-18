# 12. Storage and permissions

## Overview

Android sandboxes every app, and Termux is no exception: your files live
in a private directory that other apps cannot see, while your photos and
downloads live in *shared storage* that Termux cannot touch until you
grant permission. This chapter explains that boundary, the
`termux-setup-storage` workflow, the `~/storage/` symlink layout,
Android's scoped storage rules, practical file-transfer methods, and
what a backup actually needs to cover.

## Objectives

After this chapter you will be able to:

- Explain the difference between Termux private storage and Android
  shared storage.
- Grant and verify storage access with `termux-setup-storage`.
- Navigate the `~/storage/` symlinks and know what each one points to.
- Move files in and out of Termux by at least three different routes.
- Back up everything that lives in `~` — and nothing that doesn't.
- Recognize the Android limitations that cause "Permission denied".

## Requirements

- Completed [Linux fundamentals](../05-linux-fundamentals/README.md).
- Completed [Package management](../06-package-management/README.md).
- An Android device with Termux installed (Android 7.0+).

## Concepts

### Two storage worlds

| | Private storage | Shared storage |
|---|---|---|
| Location | `~` = `/data/data/com.termux/files/home` | `/storage/emulated/0` (aka `/sdcard`) |
| Who can see it | Only Termux (and root) | Every app with storage permission |
| Created by | Termux installation | Android |
| Unix permissions | Full — `chmod`, `chown` work | FUSE filesystem — `chmod`/`chown` mostly do nothing |
| Executable? | Yes | Generally no — Android blocks executing files there |
| Cleared when? | You clear Termux's app data | Never by Termux, but visible to file managers |

Everything you install, configure, and script belongs in `~`. Shared
storage is the exchange zone for files you want other apps (gallery,
file manager, your PC) to see.

### Permission flow

Storage access is **not** granted at install time. You must run
`termux-setup-storage`, which requests the Android storage permission
(tap **Allow**), creates an app-private folder on external storage if
an SD card exists, and creates `$HOME/storage` of symlinks into shared
storage. The official wiki notes the permission does **not** grant
write access to an external SD card or USB drives — those need extra
handling.

### Scoped storage (Android 10+)

Android 10 introduced *scoped storage*: apps no longer get a blanket
"all files" view of `/sdcard`. Termux holds the legacy/managed
permission so its symlinks keep working, but practical consequences
remain:

- `Android/data/` and `Android/obb/` are **not accessible** without root.
- Some device OEMs restrict this further — results vary by device and
  Android version.
- Files appear through a FUSE layer, so `chmod`/`chown` report
  `Operation not permitted`.
- Newly saved files may take a moment to appear in gallery apps until
  Android's media scanner indexes them.

## Procedure

### 1. Grant storage access

```bash
termux-setup-storage     # requests permission and builds ~/storage
```

Tap **Allow** on the Android dialog. If `~/storage` already exists, the
command asks whether to wipe it — safe to confirm, it only rebuilds the
symlinks; your files are not deleted.

### 2. Inspect the symlink layout

```bash
ls -la ~/storage          # list the links and their targets
```

The set of links depends on your Termux version and device. The
official wiki documents:

| Link | Points to | Contents |
|---|---|---|
| `~/storage/shared` | `/storage/emulated/0` | Root of shared storage |
| `~/storage/downloads` | `/storage/emulated/0/Download` | Browser/system downloads |
| `~/storage/dcim` | `/storage/emulated/0/DCIM` | Camera photos and videos |
| `~/storage/pictures` | `/storage/emulated/0/Pictures` | Screenshots, images |
| `~/storage/music` | `/storage/emulated/0/Music` | Audio files |
| `~/storage/movies` | `/storage/emulated/0/Movies` | Videos |
| `~/storage/external-1` | Termux-private folder on the SD card | Only if external storage exists |

Newer Termux builds also add `documents`, `podcasts`, `audiobooks`,
`media-N`, and `external-N` links — check `ls ~/storage` on your device
rather than assuming. SD cards otherwise appear as `/storage/XXXX-XXXX/`
and are generally readable but not freely writable.

### 3. Move files in and out

```bash
# Out of Termux: make a file, then publish it to shared storage
echo "hello from termux" > ~/hello.txt
cp ~/hello.txt ~/storage/downloads/      # now visible to other apps

# In from shared storage: pull a file back into your home
cp ~/storage/downloads/hello.txt ~/hello-copy.txt
cmp ~/hello.txt ~/hello-copy.txt         # silent output = identical files

# Direct navigation
cd ~/storage/shared                      # shared storage root
cd ~/storage/dcim                        # camera roll
```

Never store working scripts or executables in `~/storage` — copy them
into `~/` first and `chmod +x` there.

### 4. Other transfer routes

```bash
# A) From your PC over SSH (needs sshd — see chapter 15)
scp report.txt u0_a123@192.168.1.20:~/ # run on the PC

# B) Local HTTP server — serve a file to a browser on the same device
python -m http.server 8000 --bind 127.0.0.1   # reachable only from the phone itself
# open http://127.0.0.1:8000 in the phone's browser, then Ctrl+C to stop

# C) Android file picker (requires Termux:API app + pkg install termux-api)
termux-storage-get picked.txt            # choose any file; saved into ~
```

Dropping `--bind` exposes the server to everyone on your Wi-Fi — only
do that on networks you trust.

### 5. Back up what actually lives in `~`

| Back up | Skip |
|---|---|
| Dotfiles (`.bashrc`, `.termux/`, `.ssh/`) | `~/storage/**` — already shared, symlinks only |
| Scripts (`~/scripts`), projects, notes | `$PREFIX` — reinstall packages instead |
| Installed package list | Caches (`~/.cache`, apt cache) |

```bash
mkdir -p ~/storage/backups                       # or another shared location
pkg list-installed > ~/pkglist.txt               # record packages for reinstall
cd ~
tar czf storage/backups/termux-home-$(date +%F).tar.gz \
  --exclude=./storage --exclude=./.cache .        # archive your home directory
tar tzf storage/backups/termux-home-*.tar.gz | head   # list contents to verify
```

Restore on a fresh install with
`tar xzf <archive> -C "$HOME"` (run it from `~`), then
`pkg install $(cat pkglist.txt)` for the packages (names may need
adjustment on a new device).

## Verification

```bash
ls -la ~/storage                  # links exist and resolve
ls ~/storage/shared | head        # you can see shared storage contents
touch ~/storage/downloads/.probe  # you can WRITE to shared storage
rm ~/storage/downloads/.probe     # clean up the probe file
```

If the probe file is created and removed without errors, permission is
granted; if `~/storage` is missing or empty, re-run
`termux-setup-storage`.

## Practical example

A complete in-and-out round trip:

```bash
termux-setup-storage                                   # grant access (once)
echo "report $(date)" > ~/report.txt                  # create file in ~
cp ~/report.txt ~/storage/downloads/report.txt         # move OUT to shared storage
cp ~/storage/downloads/report.txt ~/restored.txt       # move back IN
diff ~/report.txt ~/restored.txt && echo "round trip OK"
rm ~/restored.txt ~/report.txt                         # tidy up
```

`diff` printing nothing (plus your own `echo`) confirms the file
survived the trip byte-for-byte.

## Common errors

| Symptom | Cause and fix |
|---|---|
| `ls: ~/storage: No such file or directory` | Permission never granted — run `termux-setup-storage` and tap Allow |
| `Permission denied` on `~/storage/...` even after granting | Known Android 11+ quirk — revoke the storage permission in Android Settings → Apps → Termux → Permissions, grant it again, re-run `termux-setup-storage` |
| `Operation not permitted` for `chmod`/`chown` on shared storage | FUSE filesystem does not support them — work in `~` and copy out |
| File missing from gallery/file manager | Media not indexed yet — wait, or rescan; `termux-media-scan <file>` exists if `termux-api` is installed |
| Cannot read `Android/data` | Blocked by scoped storage for all apps without root — expected behavior |
| "Do not clear app data" warnings | Clearing Termux's data in Android Settings deletes `~` **and** `~/storage/external-1` contents |

## Troubleshooting

1. Re-run `termux-setup-storage` — it rebuilds links safely.
2. Still stuck: Android Settings → Apps → Termux → Permissions →
   revoke **Storage**, grant it again (documented workaround for the
   Android 11 permission bug), then re-run `termux-setup-storage`.
3. Check you are not in a stale shell: `echo $HOME` must print
   `/data/data/com.termux/files/home`.
4. Files on shared storage won't execute? Copy to `~/` first — Android
   blocks execution from shared storage. No `~/storage/external-*`?
   Your device has no removable storage — normal.

## Security considerations

- Granting storage permission exposes **your entire shared storage**
  (photos, downloads, documents) to anything you run in Termux —
  including scripts you did not write. Revoke the permission in Android
  Settings when you don't need it.
- Do not leave an HTTP server running unattended; anyone on the network
  can read what it serves.
- Backups in `~/storage/backups` are readable by other apps — keep
  sensitive data out of shared storage, or encrypt the archive
  (`pkg install openssl` offers `openssl enc`).
- Clearing Termux app data is destructive: `~` and app-private external
  folders are wiped.

> These commands were verified against official Termux documentation,
> not tested on a physical Android device in this documentation build.

## References

- [Termux-setup-storage (Termux Wiki)](https://wiki.termux.dev/wiki/Termux-setup-storage)
- [Internal and external storage (Termux Wiki)](https://wiki.termux.dev/wiki/Internal_and_external_storage)
- [termux/termux-app](https://github.com/termux/termux-app)
- [Termux project](https://termux.dev/)

---

[← Previous guide](../11-cybersecurity/README.md) | [Back to contents](../README.md) | [Next guide →](../13-shell-scripting/README.md)
