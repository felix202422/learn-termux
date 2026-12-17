#!/data/data/com.termux/files/usr/bin/bash
# Print a quick summary of the Termux environment.
# Usage: ./scripts/check-environment.sh
set -eu

echo "== Termux environment =="
echo "Home:        $HOME"
echo "Prefix:      ${PREFIX:-not set}"
echo "Architecture: $(uname -m)"
echo "Kernel:      $(uname -r)"
echo "Shell:       ${SHELL:-unknown}"

echo
echo "== Disk usage =="
df -h "$HOME" | tail -1

echo
echo "== Installed packages (count) =="
if command -v pkg >/dev/null 2>&1; then
  pkg list-installed 2>/dev/null | wc -l
else
  echo "pkg not found"
fi

echo
echo "== Storage access =="
if [ -d "$HOME/storage/shared" ]; then
  echo "Shared storage available at ~/storage/shared"
else
  echo "Shared storage not set up (run: termux-setup-storage)"
fi
