# 6. Practical projects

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

---

[← Previous guide](05-git-and-github.md) | [Back to contents](../README.md) | [Next guide →](07-troubleshooting.md)
