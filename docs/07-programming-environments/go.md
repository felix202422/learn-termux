# Go on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Go (Golang) compiles to small, fast native binaries with no runtime
dependencies — an excellent fit for phones. Termux's package is named
**`golang`** (not `go`). **Use cases:** single-binary CLI tools,
network services, concurrency-heavy jobs, and cross-compiling utilities
you can copy to other machines.

## Objectives

- Install the Go toolchain and verify it.
- Understand where Go keeps its module and build caches.
- Create, run and build a small Go program.
- Update or remove the toolchain.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- Roughly 500 MB free for the toolchain and caches (`df -h ~`).

## Concepts

- Package name: `golang` (confirmed in the official
  `termux/termux-packages` repository). Binaries installed: `go`,
  `gofmt`.
- Go modules (`go.mod`) manage dependencies per project; there is no
  separate package manager to install.
- `GOPATH` defaults to `~/go`, and the build cache lives under
  `~/.cache/go-build` — both inside your home directory on Termux.

## Procedure

### 1. Installation

```bash
pkg install golang
```

### 2. Version verification

```bash
go version         # prints "go version go1.x.x android/arm64 ..." (varies)
go env GOPATH GOCACHE GOROOT   # prints three paths under $PREFIX or $HOME
```

### 3. Initial configuration

Nothing is required to start. Optional, useful settings:

```bash
echo 'export PATH="$PATH:$HOME/go/bin"' >> ~/.bashrc   # installed binaries
go env -w GOFLAGS=-mod=readonly                        # safe defaults
go env -w GOPROXY=https://proxy.golang.org,direct      # explicit module proxy
```

`go env -w` writes to Go's own config file, so the settings survive
session restarts.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-go
cd ~/projects/hello-go
go mod init example.com/hello    # creates go.mod
nano main.go
```

```go
package main

import (
	"fmt"
	"os"
	"runtime"
)

func main() {
	who := "Termux"
	if len(os.Args) > 1 {
		who = os.Args[1]
	}
	fmt.Printf("Hello, %s!\n", who)
	fmt.Printf("Go %s on %s/%s\n", runtime.Version(), runtime.GOOS, runtime.GOARCH)
}
```

### 5. Running the practical example

```bash
go run .          # compiles and runs in one step (no binary left behind)
go run . Android  # with an argument: "Hello, Android!"
go build -o hello .   # produce a standalone binary
./hello               # run it
```

Version strings and the `android/arm64`-style platform details vary by
device and release.

## Updating and removing the environment

```bash
pkg upgrade golang          # update the toolchain (preferred)
go install example.com/tool@latest   # update a tool installed via 'go install'
pkg uninstall golang        # remove Go and its caches' toolchain
rm -rf ~/go ~/.cache/go-build        # reclaim space afterwards
```

Termux ships one Go version; there is no version manager for it.

## Common errors

| Symptom | Fix |
|---|---|
| `go: command not found` | The package is `golang`, not `go`: `pkg install golang`, then open a new session |
| `go.mod file not found` | Run `go mod init <module-path>` in the project directory, or `cd` into an existing module |
| `dial tcp ...:443: i/o timeout` fetching modules | Network/proxy issue — check connectivity, retry, or set `GOPROXY` (see above) |
| `fatal error: ...` or signal 9 during builds | Android killed a long build — keep Termux foregrounded or run `termux-wake-lock` |
| `no such file or directory: ./hello` | You did not run `go build`, or built for a different architecture (`GOARCH`) |
| `permission denied` writing build cache | Check `df -h ~` (full storage) and ownership of `~/.cache` |

## Troubleshooting

1. `go env` — dump all settings when something looks wrong.
2. `go vet ./...` — static checks that catch many mistakes early.
3. `go clean -cache` — free space if the build cache grows too large.
4. For module download problems, `GOPROXY=direct go get ...` bypasses
   the proxy (needs direct network access).

## Known limitations on Android

- No root/`sudo`; installs go to `$PREFIX/bin` and `~/go/bin`.
- CGO-enabled builds need the C toolchain (`pkg install clang make`);
  pure-Go builds need nothing extra.
- Cross-compiling to Linux/macOS/Windows works from Termux (set
  `GOOS`/`GOARCH`), but you cannot run foreign binaries on Android.
- Android's background process killing can interrupt long builds
  (`[Process completed (signal 9) - press Enter]`) — see chapter README.
- Terminal-only: Go has no GUI story here beyond what other tools provide;
  the language and standard library work fully on Android.

## Security considerations

- `go install pkg@latest` downloads and executes build code from remote
  modules — prefer pinned versions in `go.mod`/`go.sum` for projects.
- Commit `go.sum`; verify dependencies with `go mod verify`.
- Keep the toolchain upgraded for compiler and stdlib security fixes.

## References

- [Development Environments — Go (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [termux/termux-packages (`packages/golang`)](https://github.com/termux/termux-packages/tree/master/packages/golang)
- [Go documentation](https://go.dev/doc/)
- [Go modules reference](https://go.dev/ref/mod)

---

[? Chapter overview](README.md)

