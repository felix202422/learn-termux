# 📡 10. Networking

> [!NOTE]
> **⏱ 60-second summary:** You will learn to read IP addresses, verify
> connectivity, query DNS, fetch data with `curl`/`wget`, connect over
> SSH and move files, then diagnose failures layer by layer — turning a
> phone into a network troubleshooting workstation. The chapter also
> states the legal rules that apply before you run any scanner.

## Overview

Termux turns an Android phone into a network troubleshooting
workstation: IP addresses, connectivity, DNS, HTTP, SSH, file transfer,
diagnostics, and an authorized, lab-only introduction to `nmap`.

## Objectives

After this chapter you will be able to:

- Read an IPv4 address and prefix (`ip addr`) and know the private ranges.
- Verify connectivity, interfaces, routes, and DNS from Termux.
- Fetch an API response and download a file with `curl` and `wget`.
- Connect to a server you control with `ssh`; move files with `scp`/`sftp`.
- Diagnose common problems with `ss`, `traceroute`, and `dig`.
- State the legal rules that apply before running any scanner.

## Requirements

- Completed [Package management](../06-package-management/README.md),
  an active internet connection, and — for the SSH sections — a server
  you own or administer.

## Concepts

### IP addressing — the practical subset

An IPv4 address is four numbers separated by dots, e.g. `192.168.1.42`.
The prefix after the slash says how many bits identify the **network**
versus the **host**:

| Prefix | Mask | Meaning |
|---|---|---|
| `/8` | 255.0.0.0 | Huge network (one octet for hosts) |
| `/16` | 255.255.0.0 | 65k hosts |
| `/24` | 255.255.255.0 | 254 usable hosts — the common home/office LAN |
| `/30` | 255.255.255.252 | 2 hosts — point-to-point link |

- Private ranges: `10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`
  (home networks are usually `192.168.1.0/24`).
- Your router hands out private addresses and does NAT — many devices
  share one public address, so you can browse out but cannot be reached
  from outside without port forwarding.

### DNS and ports

DNS turns names into addresses (`A`, `AAAA`, `CNAME`, `MX`, `NS`
records) through a resolver — often your router, or `8.8.8.8`.
Services listen on **ports**: `22` SSH, `80` HTTP, `443` HTTPS. DNS
queries use UDP; large answers fall back to TCP.

## Procedure

### 1. Install the networking toolkit

```bash
pkg update && pkg upgrade                 # refresh package lists and upgrade
pkg install iproute2 dnsutils curl wget \  # ip/ss, dig/nslookup/host, HTTP clients
  openssh net-tools traceroute            # SSH, legacy ifconfig/netstat, route tracing
```

`ping` ships already present; prefer `iproute2`'s `ip`/`ss`. The
legacy `net-tools` output is often **limited on Android 10+** (see
errors below). Unknown name? Run `pkg search <keyword>`.

### 2. Check connectivity

```bash
ping -c 4 8.8.8.8        # ping by IP: tests raw connectivity (4 packets, then stops)
ping -c 4 example.com     # by name: tests DNS resolution too
curl -Is https://example.com | head -n 1   # HTTP fallback: prints a status line
```

Reply times show latency; `100% packet loss` means no replies.
**Device-dependent caveat:** some devices or networks block ICMP, so
`ping` can fail while browsing works — use the `curl` check to confirm.

### 3. Interfaces, addresses, and routes

```bash
ip addr                 # list interfaces (wlan0, rmnet…) and their addresses
ip route                # routing table; "default via …" is your gateway
ip -4 addr show wlan0 | grep inet    # your Wi-Fi IPv4 address, one line
```

Legacy `ifconfig`/`route -n`/`netstat -rn` still install but may hit
`Permission denied` on `/proc/net` (Android 10+) — `ip` uses the
kernel netlink API and is the reliable choice.

| ❌ Don't | ✅ Do |
|---|---|
| `ifconfig` / `netstat -rn` on Android 10+ — may hit `Permission denied` on `/proc/net` | `ip addr` / `ip route` — netlink API, reliable on modern Android |
| Assume `ping` failure means "no internet" | Confirm with `curl -Is https://example.com` — ICMP may just be blocked |

### 4. DNS lookups

```bash
dig example.com A +short       # just the IPv4 answer
dig example.com MX             # mail servers for the domain
dig @9.9.9.9 example.com NS    # ask a specific resolver for name servers
dig -x 8.8.8.8                # reverse lookup: IP -> name
nslookup example.com           # simpler, script-friendly lookup
host example.com               # one-line output
```

All three tools come from the `dnsutils` package.

### 5. HTTP with curl and wget

```bash
curl -s https://api.github.com/repos/termux/termux-packages   # fetch JSON to the screen
curl -sI https://example.com                                  # -I: headers only (HEAD request)
curl -sL -o page.html https://example.com                     # -o: save to file; -L: follow redirects
curl -fsSL -o release.zip -C - https://example.com/file.zip    # -f fail on HTTP errors, -C - resume
wget -c https://example.com/file.zip                          # wget: resumable download (-c)
```

Useful flags: `-s` silent, `-v` verbose, `-w '%{http_code}\n'` status
code only; `jq` (`pkg install jq`) pretty-prints JSON.

### 6. SSH client (connecting out)

```bash
ssh user@example.com                    # connect as user (default port 22)
ssh-keygen -t ed25519 -C "termux@phone" # create a key pair (accept the default path)
cat ~/.ssh/id_ed25519.pub | ssh user@example.com \
  "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"   # install your public key remotely
```

With the key installed you log in without a password; use
`ssh -p PORT` for non-standard ports. Termux can also **run** an
[sshd](../glossary.md#sshd) server (port `8022`) — see
[Advanced workflows](../15-advanced-workflows/README.md).

### 7. File transfer with scp and sftp

```bash
scp report.txt user@example.com:~/        # upload one file
scp -r user@example.com:projects/ ./      # download a directory recursively
sftp user@example.com                     # interactive shell (get/put/ls/exit)
```

### 8. Diagnostics

```bash
ss -tln          # TCP sockets currently listening (t=TCP, l=listening, n=numeric)
ss -tn           # established TCP connections (no name resolution, faster)
traceroute -n example.com   # path packets take; -n skips DNS for speed
tracepath example.com       # lighter alternative if traceroute lacks permissions
```

`traceroute` needs raw sockets and may fail with `socket: Operation
not permitted` — `tracepath` usually works without them. Use both only
on networks you administer.

### 9. nmap — authorized lab use only

> [!IMPORTANT]
> **Legal/authorization requirement.** Scanning systems you do not own
> or lack explicit, documented permission to test is illegal in most
> jurisdictions and violates this repository's
> [security policy](../../SECURITY.md). Only scan your own devices,
> your own networks, or targets inside a written engagement/bug-bounty
> scope. Nothing in this chapter grants — or is meant to grant — access
> to anyone else's devices. Read
> [Cybersecurity and responsible use](../11-cybersecurity/README.md)
> before running any scanner.

```bash
pkg install nmap                       # network mapper
nmap -sn 192.168.1.0/24                # host discovery on YOUR home network
nmap -sV -p 22,80,443 192.168.1.10     # detect services on ONE device you own
nmap --version                         # confirm installation
```

`-sn` lists live hosts; `-sV` identifies service versions. Scan types
needing raw sockets (e.g. `-sS`) may fail without root — an Android
limitation, not a bug.

## Verification

```bash
which ip dig curl ssh nmap traceroute   # each should print a path under $PREFIX/bin
ip route | grep default                 # shows your default gateway
curl -s -o /dev/null -w '%{http_code}\n' https://example.com   # prints an HTTP status code
```

All paths under `$PREFIX/bin` plus a numeric status code means the
networking stack is working; exact values vary by network.

## Practical example

A 30-second network health check:

```bash
#!/data/data/com.termux/files/usr/bin/bash
set -u
echo "== gateway =="
ip route | grep default || echo "NO DEFAULT ROUTE"
echo "== DNS =="
dig +short example.com || echo "DNS FAILED"
echo "== HTTP =="
curl -s -o /dev/null -w 'HTTP %{http_code} in %{time_total}s\n' https://example.com \
  || echo "HTTP FAILED"
```

Save as `~/scripts/netcheck.sh`, run `bash ~/scripts/netcheck.sh` —
the failing section narrows the problem to routing, DNS, or the
application layer.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Put the script in `~/scripts/netcheck.sh` and run it:

```bash
mkdir -p ~/scripts
# paste the script into ~/scripts/netcheck.sh
bash ~/scripts/netcheck.sh
```

Expect three sections: gateway (`default via …`), DNS addresses for
`example.com`, and an HTTP status code with total time. A `FAILED`
line marks the layer to fix first.

</details>

## Common errors

| Symptom | Cause and fix |
|---|---|
| `ping: 100% packet loss` or `sendmsg: Operation not permitted` | ICMP blocked by device/network (device-dependent) — verify with `curl -Is https://example.com` |
| `dig: command not found` | Install it: `pkg install dnsutils` |
| `ifconfig: cannot open /proc/net/dev (Permission denied)` | Android 10+ restricts `/proc/net` — use `ip addr` |
| `curl: (6) Could not resolve host` | DNS problem — test with `dig`, or retry after `ip route` shows a default gateway |
| `ssh: Connection refused` | Nothing listening on that port/host — check the server and port |

## Troubleshooting

1. **Layer by layer:** gateway (`ip route`) → DNS (`dig`) → HTTP
   (`curl`) → application; fix the first failing layer. If an IP works
   but a name fails, the problem is DNS.
2. **[Repo](../glossary.md#package-repository-repo) problems:**
   `termux-change-repo`
   ([Package management](../06-package-management/README.md)).
   **SSH hangs:** correct port, same network, server running; test with
   `nc -vz host port` (`pkg install netcat-openbsd`).

When a host will not answer, this flow shows where to look next:

```mermaid
flowchart TD
    A["Host unreachable"] --> B{"ping works?"}
    B -->|"Yes"| C["Connection is fine<br/>check DNS or the service"]
    B -->|"No"| D{"tracepath shows<br/>where it stops"}
    D -->|"Stops near you"| E["Local network issue<br/>Wi-Fi, VPN, hotspot"]
    D -->|"Reaches the host"| F["Host or network<br/>is blocking the traffic"]
```

## Security considerations

- Never disable `StrictHostKeyChecking` to silence an SSH warning, and
  keep `~/.ssh/id_ed25519` private and out of every repository.
- Do not pipe downloaded scripts into a shell (`curl … | sh`) — read
  them first.
- Run scanners only against systems you own or are authorized to test;
  treat fetched data as untrusted and verify checksums.

> [!NOTE]
> These commands were verified against official Termux documentation,
> not tested on a physical Android device in this documentation build.

## References

- [Termux project](https://termux.dev/)
- [Termux Wiki](https://wiki.termux.dev/)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [curl documentation](https://curl.se/docs/)
- [OpenSSH manual](https://www.openssh.com/manual.html)
- [Nmap reference guide](https://nmap.org/book/man.html)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Disabling `StrictHostKeyChecking` to silence an SSH warning** → fix the host key instead — that check is what proves the server is who it claims to be.
> - **Treating `ping` failure as "no network"** → confirm with `curl -Is https://example.com` — many devices and networks block ICMP while HTTP works.
> - **Reaching for `ifconfig` on Android 10+** → use `ip addr` — the legacy tools read `/proc/net` and are often denied.
> - **Running nmap against a network you do not own** → scan only your own devices or a written engagement scope — unauthorized scanning is illegal in most jurisdictions.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `ping -c 4 8.8.8.8` | Test raw connectivity with 4 packets |
| `ip addr` | List interfaces and their addresses |
| `ip route` | Show the routing table and default gateway |
| `dig example.com A +short` | Print just the IPv4 answer for a name |
| `curl -sI https://example.com` | Fetch headers only (HEAD request) |
| `wget -c https://example.com/file.zip` | Resumable download |
| `ssh user@example.com` | SSH in as `user` on the default port |
| `scp report.txt user@example.com:~/` | Upload one file |
| `ss -tln` | List TCP sockets currently listening |
| `traceroute -n example.com` | Trace the path packets take, no DNS |
| `nmap -sn 192.168.1.0/24` | Discover live hosts on your own network |

[← Previous guide](../09-databases/README.md) | [Back to contents](../README.md) | [Next guide →](../11-cybersecurity/README.md)
