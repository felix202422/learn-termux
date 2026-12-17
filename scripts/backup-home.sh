#!/data/data/com.termux/files/usr/bin/bash
# Create a compressed backup of the Termux home directory.
# The archive is written to shared storage so it survives an uninstall.
# Usage: ./scripts/backup-home.sh [destination-directory]
set -eu

if [ ! -d "$HOME/storage/shared" ]; then
  echo "Shared storage is not available. Run: termux-setup-storage" >&2
  exit 1
fi

destination_dir="${1:-$HOME/storage/shared/termux-backups}"
archive="$destination_dir/termux-home-$(date +%Y-%m-%d).tar.gz"

mkdir -p "$destination_dir"
cd "$HOME"
tar -czf "$archive" --exclude=./storage .
echo "Backup created: $archive"
echo "Remember to copy it somewhere safe — one copy is not a backup."
