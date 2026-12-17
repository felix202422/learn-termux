# Scripts

Optional helper scripts for Termux. They are small, readable, and meant
to be read before running — as all scripts should be.

| Script | Purpose |
|---|---|
| [`check-environment.sh`](check-environment.sh) | Print a summary of the Termux environment, disk usage, package count, and storage access |
| [`backup-home.sh`](backup-home.sh) | Create a compressed backup of `~` in `~/storage/shared/termux-backups` |

## Usage

```bash
chmod +x scripts/check-environment.sh
./scripts/check-environment.sh
```

## Notes

- The shebang `#!/data/data/com.termux/files/usr/bin/bash` is the
  standard Termux path — do not use `#!/bin/bash`, which does not exist
  on Android.
- These scripts have been reviewed against official Termux behavior but
  **not executed on a physical Android device** in this documentation
  build. If one fails on your device, please open an issue with the
  output.
- `backup-home.sh` requires `termux-setup-storage` to have been run.

---

[← Repository README](../README.md)
