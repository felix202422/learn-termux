# JavaScript (Node.js) on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Node.js runs JavaScript outside the browser. Termux provides the current
release as `nodejs` and the long-term support line as `nodejs-lts`, each
including `npm`. **Use cases:** REST APIs, CLI tools, build scripts,
real-time services, and learning JavaScript end-to-end on one device.

## Objectives

- Install Node.js and `npm`, and confirm both run.
- Keep dependencies local to a project instead of global.
- Build and run a small HTTP API.
- Update, switch versions and remove Node.js cleanly.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- For native modules: `pkg install build-essential python` (the Termux
  Wiki recommends both when installing npm packages with C++ addons).

## Concepts

- `nodejs` (current) and `nodejs-lts` are mutually exclusive — only one
  can be installed at a time. Check what is current with
  `pkg search nodejs`.
- `npm install <pkg>` installs **into the project** (`node_modules`);
  `npm install -g <pkg>` installs into `$PREFIX` — use globals sparingly.
- `pkg install yarn` provides Yarn as an alternative package manager.

## Procedure

### 1. Installation

```bash
pkg install nodejs          # current release
# or
pkg install nodejs-lts      # LTS line
```

### 2. Version verification

```bash
node --version     # prints "v2x.x.x" (varies by release)
npm --version      # prints the npm version bundled with it
```

### 3. Initial configuration

```bash
npm config set init-author-name "Your Name"
npm config get cache        # shows npm's cache directory under $HOME
```

Prefer project-local installs; avoid `npm install -g` unless the tool is
genuinely global (like a linter you use everywhere).

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-api
cd ~/projects/hello-api
npm init -y            # creates package.json with defaults
nano server.js
```

```javascript
const http = require('http');
const os = require('os');

const port = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'ok', uptime: process.uptime() }));
    return;
  }
  res.writeHead(200, { 'Content-Type': 'text/plain' });
  res.end(`Hello from Node on ${os.hostname()}!\n`);
});

server.listen(port, '127.0.0.1', () => {
  console.log(`listening on http://127.0.0.1:${port}`);
});
```

### 5. Running the practical example

```bash
node server.js               # start the server; it prints the local URL
```

In a second Termux session (swipe from the left edge → new session):

```bash
curl http://127.0.0.1:3000/          # prints the greeting
curl http://127.0.0.1:3000/health    # prints JSON with uptime
```

Stop the server with `Ctrl+C`. Version strings and hostname output vary
by device.

## Updating and removing the environment

```bash
pkg upgrade nodejs              # update through Termux's package manager
npm update                      # update dependencies in the current project
pkg uninstall nodejs            # remove Node.js entirely
```

To switch between current and LTS: `pkg uninstall nodejs && pkg install
nodejs-lts`. Do not use `nvm`/`n`-style version managers unless you have
a reason — on Termux the package manager is the supported way to get
Node.

## Common errors

| Symptom | Fix |
|---|---|
| `node: command not found` | `pkg install nodejs`, then open a new session |
| `Both nodejs and nodejs-lts cannot be installed` | They conflict; uninstall one first |
| Native module build fails (`gyp ERR!`) | `pkg install build-essential python`, delete `node_modules`, retry `npm install` |
| `EACCES: permission denied` on global install | Do not use `sudo` (it does not exist); install globals only as your Termux user, or better, install locally |
| Build/download ends with `[Process completed (signal 9) - press Enter]` | Android killed the process — keep Termux foregrounded or run `termux-wake-lock` |
| `EAI_AGAIN` / network errors from npm | Check connectivity, retry, or `termux-change-repo` if package downloads fail |

## Troubleshooting

1. `which node npm` — both should point inside `$PREFIX/bin`.
2. `npm ls` — inspect the project dependency tree.
3. `npm cache clean --force` before retrying a corrupted install.
4. If `npm` behaves oddly after a Node upgrade, remove `node_modules`
   and reinstall dependencies.

## Known limitations on Android

- No root/`sudo`; global packages go to `$PREFIX/lib/node_modules`.
- Only one of `nodejs`/`nodejs-lts` at a time, and Termux does not keep
  older versions — after a major upgrade, native addons may need
  recompiling.
- Binding to ports below 1024 and to `0.0.0.0` works, but other apps on
  the device (and Android 16+ background restrictions) may affect how
  reachable your server is from outside Termux — test locally first.
- GUI/desktop tooling around Node (some IDEs, Electron apps) does not
  run; the runtime and `npm` ecosystem work normally.
- Long `npm install` runs can be killed in the background (see the
  chapter README).

## Security considerations

- `npm install` executes package lifecycle scripts — review unfamiliar
  packages and prefer a lockfile (`package-lock.json`) for reproducible,
  audited installs.
- Run `npm audit` regularly and update dependencies.
- Bind development servers to `127.0.0.1` unless you deliberately need
  LAN access.

## References

- [Node.js (Termux Wiki)](https://wiki.termux.dev/wiki/Node.js)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [Node.js documentation](https://nodejs.org/docs/latest/api/)
- [npm documentation](https://docs.npmjs.com/)

---

[? Chapter overview](README.md)

