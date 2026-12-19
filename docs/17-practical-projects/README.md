# 🧰 17. Practical projects

> [!NOTE]
> **⏱ 60-second summary:** Four small, complete projects that combine
> everything in the guide: a Python program, a local web server, an
> automated backup script, and a Git-tracked notes repository. Each one
> is a few commands you can run end to end on a fresh install. Pick any
> order — when the "Success looks like" column matches your screen, the
> project is done.

## Overview

Put the previous chapters together with four complete, runnable
projects. Each project states which chapters it draws on.

## Objectives

By the end you will have:

- Run a Python program from start to finish.
- Served a website from your phone.
- Automated a backup with a shell script.

## Requirements

- Chapters 3–5 completed (installation, configuration, [shell](../glossary.md#shell) basics).
- Project 2 and 3 assume `python` and `bash` are installed.

## Project 1: Python hello world

```bash
mkdir -p ~/projects/hello-termux
cd ~/projects/hello-termux
printf 'print("Hello from Android")\n' > app.py
python app.py
```

## Project 2: Local web server

Create a test page and serve it locally:

```bash
mkdir -p ~/projects/site
cd ~/projects/site
printf '<h1>Hello from Termux</h1>\n' > index.html
python -m http.server 8000
```

On the same phone, open `http://127.0.0.1:8000` in a browser. Stop the server with `Ctrl+C`.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Add a second page and link to it:

```bash
printf '<p><a href="about.html">About</a></p>\n' >> index.html
printf '<h1>About this site</h1>\n' > about.html
```

Reload the browser — the link works because
`python -m http.server` serves every file in the current directory.
Stop the server with `Ctrl+C` when you are done.

</details>

## Project 3: Simple backup script

```bash
mkdir -p ~/bin
nano ~/bin/backup-notes.sh
```

Example script:

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -eu
source="$HOME/notes"
destination="$HOME/storage/shared/termux-backups/notes-$(date +%Y-%m-%d)"
mkdir -p "$destination"
cp -r "$source"/. "$destination"/
printf 'Backup created at %s\n' "$destination"
```

Make it executable and run it:

```bash
chmod +x ~/bin/backup-notes.sh
~/bin/backup-notes.sh
```

Test scripts with sample data first and verify the destination before deleting anything.

## Project 4: Version-control a project with Git

Combine [Git and GitHub](../08-git-and-github/README.md) with a real
file:

```bash
mkdir -p ~/projects/my-notes && cd ~/projects/my-notes
git init
printf '# My notes\n\nLearned: pipes and redirection.\n' > NOTES.md
git add NOTES.md
git commit -m "Add first note"
```

To publish it, create an empty repository on GitHub and follow
[chapter 8](../08-git-and-github/README.md#clone-a-repository) to add the
remote and push.

## Verification

Each project is complete when its final command produces the expected
result:

| Project | Success looks like |
|---|---|
| 1 | `python app.py` prints `Hello from Android` |
| 2 | The browser loads your page at `http://127.0.0.1:8000` |
| 3 | The script prints `Backup created at …` and files exist at the destination |
| 4 | `git log --oneline` shows your commit |

## Security considerations

- Never commit credentials or personal data to a Git repository.
- Backups written to shared storage are visible to other apps — keep
  sensitive data out of them or encrypt it first.

## Next steps

- Automate one of these projects — see
  [Shell scripting](../13-shell-scripting/README.md) and
  [Advanced workflows](../15-advanced-workflows/README.md).
- Add your own project by opening a pull request (see
  [CONTRIBUTING.md](../../CONTRIBUTING.md)).

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Running `python -m http.server` on a public network** → keep it on
>   `127.0.0.1` for testing — the default binds every interface and
>   shares your folder with anyone nearby.
> - **Deleting `$HOME/notes` after a "successful" backup** → verify the
>   copied files open correctly first — a backup you have never restored
>   is not yet a backup.
> - **Committing secrets in `NOTES.md` or `.env`** → check
>   `git log -p` before pushing — a pushed secret must be rotated, not
>   just removed.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `python app.py` | Run your first Python program |
| `python -m http.server 8000` | Serve the current folder on port 8000 |
| `curl -s http://127.0.0.1:8000` | Fetch the page from the terminal |
| `chmod +x ~/bin/backup-notes.sh` | Make your backup script executable |
| `git init && git add . && git commit -m "…"` | Start tracking a project |
| `git log --oneline` | Confirm your commits landed |

[← Previous guide](../16-maintenance-and-troubleshooting/README.md) | [Back to contents](../README.md)
