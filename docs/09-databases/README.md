# 9. Databases

## Overview

This chapter covers the two database options that are straightforward to
run on Termux: **SQLite** (a file-based engine — no server at all) and
**PostgreSQL** (a full client/server engine running locally). Both are
official Termux packages, both work without root, and both are used here
to store structured data from your own projects.

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Objectives

After this chapter you will be able to:

- Choose between SQLite and PostgreSQL, create/query/back up an SQLite
  database, and initialise, start, use and stop a PostgreSQL server.
- Avoid the Android-specific pitfalls that affect long-running servers.

## Requirements

- Completed [Package management](../06-package-management/README.md).
  [Programming environments](../07-programming-environments/README.md)
  helps but is not required.
- A few hundred MB of free storage for PostgreSQL (`df -h ~`).

## Concepts

### Comparison

| | SQLite | PostgreSQL |
|---|---|---|
| Package | `sqlite` | `postgresql` |
| Architecture | One database **file**, no server process | Client/server: a `postgres` daemon must run |
| Commands | `sqlite3` | `initdb`, `pg_ctl`, `createdb`, `createuser`, `psql` |
| Concurrency | Single writer, many readers | Full multi-user concurrency |
| Setup | `pkg install sqlite`, then type | `initdb` once, then start the server each session |
| Best for | Offline/mobile apps, prototypes, small data, learning SQL | Apps needing users, roles, rich SQL, larger data |
| Data location | Any file you choose (e.g. `~/data/app.db`) | Cluster directory (`$PREFIX/var/lib/postgresql` here) |

**Other engines:** MySQL/MariaDB availability in Termux has changed over
time — do not assume a package name. Check your device with
`pkg search mariadb` / `pkg search mysql`, and prefer SQLite or
PostgreSQL for a supported, documented path.

## SQLite

### Installation and verification

```bash
pkg install sqlite
sqlite3 --version    # prints the SQLite version, e.g. 3.x.y (varies)
```

SQLite needs no configuration and no server: the `sqlite3` command opens
(or creates) a database file directly. Back up with
`sqlite3 app.db ".backup backup.db"` — that produces a consistent copy
even while the database is in use (`cp` is safe only when nothing else
has the file open).

### Creating a database and running queries

```bash
mkdir -p ~/data
cd ~/data
sqlite3 inventory.db "CREATE TABLE items (id INTEGER PRIMARY KEY, name TEXT NOT NULL, qty INTEGER);"
sqlite3 inventory.db "INSERT INTO items (name, qty) VALUES ('USB cable', 3), ('phone stand', 1);"
sqlite3 inventory.db -header -column "SELECT * FROM items;"
```

Prefer an interactive session? Run `sqlite3 inventory.db` alone, type
the same statements (each ends with `;`), and leave with `.quit`.

## PostgreSQL

The steps below follow the official Termux Wiki page (see References).

### 1. Installation

```bash
pkg install postgresql
```

### 2. Initialise the data directory (once)

```bash
mkdir -p $PREFIX/var/lib/postgresql
initdb $PREFIX/var/lib/postgresql
```

`initdb` creates the cluster's system catalogs and configuration files.
Do **not** run it again in a directory that already holds data.

### 3. Start the server

```bash
pg_ctl -D $PREFIX/var/lib/postgresql start
pg_ctl -D $PREFIX/var/lib/postgresql status   # confirm it is up
```

`start` prints a short confirmation whose wording varies by PostgreSQL
version.

### 4. Create a user and a database

```bash
createuser --superuser --pwprompt yourUserName    # prompts for a password
createdb mydb                                     # database owned by your Termux user
```

### 5. Use it

```bash
psql mydb
```

You get a `mydb=#` prompt. Useful meta-commands: `\dt` (list tables),
`\d items` (describe), `\q` (quit).

### 6. Stop the server

```bash
pg_ctl -D $PREFIX/var/lib/postgresql stop
```

Stop it when you are done — a forgotten server keeps running and drains
battery.

### Backing up PostgreSQL

Logical backup (works while the server runs):

```bash
pg_dump mydb > ~/data/mydb-backup.sql
# later: createdb mydb_restore && psql mydb_restore < ~/data/mydb-backup.sql
```

Physical backup of the data directory — stop the server first, then copy
the whole cluster:

```bash
pg_ctl -D $PREFIX/var/lib/postgresql stop
tar czf ~/data/postgres-cluster-$(date +%Y%m%d).tar.gz -C $PREFIX/var/lib postgresql
```

## Verification

```bash
sqlite3 --version && psql --version        # version numbers for both clients
pg_ctl -D $PREFIX/var/lib/postgresql status # reports whether the server runs
```

The end-to-end PostgreSQL check is: start the server, `psql mydb`, run
`SELECT 1;`, then `\q` and stop the server.

## Practical example

A single flow that uses both engines:

```bash
# --- SQLite ---
mkdir -p ~/data && cd ~/data
sqlite3 notes.db "CREATE TABLE IF NOT EXISTS notes (id INTEGER PRIMARY KEY, body TEXT);"
sqlite3 notes.db "INSERT INTO notes (body) VALUES ('first note from Termux');"
sqlite3 notes.db -header -column "SELECT * FROM notes;"

# --- PostgreSQL ---
pg_ctl -D $PREFIX/var/lib/postgresql start
createdb notesdb
psql notesdb -c "CREATE TABLE notes (id serial PRIMARY KEY, body text);"
psql notesdb -c "INSERT INTO notes (body) VALUES ('first note in postgres');"
psql notesdb -c "SELECT * FROM notes;"
pg_ctl -D $PREFIX/var/lib/postgresql stop
```

Expected result: each `SELECT` prints one row containing your note.
Exact column formatting and version banners vary by device and release.

## Common errors

| Symptom | Fix |
|---|---|
| `sqlite3: command not found` | `pkg install sqlite` |
| `initdb: command not found` | `pkg install postgresql`, then open a new session |
| `initdb: directory ... exists and is not empty` | Initialise a fresh directory, or move the old one aside — never re-init over real data |
| `pg_ctl: could not start server` | Check the directory exists and is yours, then run `postgres -D $PREFIX/var/lib/postgresql` in the foreground to see the real error |
| `psql: connection failed ... Is the server running?` | `pg_ctl -D $PREFIX/var/lib/postgresql start` |
| `psql: FATAL: password authentication failed` | Use the password set by `createuser --pwprompt`, or connect as your local user with `psql -d mydb` |
| Server ends with `[Process completed (signal 9) - press Enter]` | Android killed it — keep Termux foregrounded, or run `termux-wake-lock` before starting |

## Troubleshooting

1. PostgreSQL startup problems: run the server in the foreground
   (`postgres -D $PREFIX/var/lib/postgresql`) — its messages are far
   clearer than `pg_ctl`'s summary, and a successful `initdb` leaves
   `PG_VERSION` and `base/` in the cluster directory.
2. If `psql` connects but a table is missing you are probably in another
   database (`\l` lists them all); if the server vanished after switching
   apps, run the same `pg_ctl start` again — your data is on disk.

## Known limitations on Android

- **No root, no `sudo`** — everything runs as your Termux user, so the
  data directory must be one you own (`$PREFIX/var/lib/postgresql` here).
- **Servers die in the background.** Android 12+ aggressively stops
  background processes: a server left running while Termux is
  backgrounded may end with
  `[Process completed (signal 9) - press Enter]`. Keep Termux in the
  foreground or run `termux-wake-lock`.
- **No boot integration** — after a reboot or force-stop you must start
  the server again yourself.
- **Local-only by design** — a default setup serves connections from the
  Termux app; exposing it to other devices needs deliberate configuration
  and is out of scope here.
- SQLite has none of these issues: no server, no background process, so
  it is the default choice on Android.

## Security considerations

- Keep PostgreSQL **local**: do not edit `pg_hba.conf` or
  `listen_addresses` to accept remote connections unless you fully
  understand the risk.
- Use passwords (`createuser --pwprompt`) even for local users, and never
  commit them to version control.
- Backups hold your data in clear text: keep them in the app sandbox and
  move copies to shared storage (via `termux-setup-storage`) only
  deliberately. SQLite files inherit their location's permissions, so
  keep databases out of world-readable folders.
- Stop servers you are not using: less running code means less to attack
  and less battery drain.

## References

- [Postgresql (Termux Wiki)](https://wiki.termux.dev/wiki/Postgresql)
- [Package Management (Termux Wiki)](https://wiki.termux.dev/wiki/Package_Management)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [SQLite documentation](https://sqlite.org/docs.html)
- [PostgreSQL documentation](https://www.postgresql.org/docs/)

---

[← Previous guide](../08-git-and-github/README.md) | [Back to contents](../README.md) | [Next guide →](../10-networking/README.md)
