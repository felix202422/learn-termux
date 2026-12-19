# 📱 2. Requirements and compatibility

> [!NOTE]
> **⏱ 60-second summary:** This chapter teaches you to check your
> Android version and CPU type before installing, classify your device
> as supported or unsupported, and understand Android limits — like
> phantom-process killing — that affect Termux. Checking first saves you
> from installing a build that cannot work on your phone.

## Overview

Termux has specific Android version and CPU [architecture](../glossary.md#android-architecture-arm64-arm-x86_64) requirements, and
Android itself limits what any terminal app can do. Check this chapter
before installing so you can separate *supported*, *recommended*, and
*unsupported* configurations.

## Objectives

After this chapter you will be able to:

- Check your Android version and CPU architecture.
- Classify a device as supported or unsupported before installing.
- Recognize known Android limitations that affect Termux.

## Requirements

- An Android phone or tablet.
- The ability to open **Settings → About phone** on the device.

## Concepts

### Android version support

| Configuration | Status | Notes |
|---|---|---|
| Android 7.0 and newer | **Supported** | Full support for the app and package updates. This is the official minimum for current releases. |
| Android 12 / 13+ | **Supported, with caveats** | Android's phantom-process killing can terminate long-running processes (see below). |
| Android 5 and 6 | **Unsupported for packages** | App-only builds exist on GitHub without any package updates. Do not use these as a learning environment. |
| Android 4 | **Not supported** | No builds. |

Sources: [termux-app README](https://github.com/termux/termux-app) —
support for Android 5 and 6 was dropped for packages on 2020-01-01.

> [!WARNING]
> **Do not treat any list here as a device guarantee.** Compatibility
> also depends on your manufacturer's battery and process-management
> policies. The checks below are the ones you can perform yourself.

### CPU architecture support

Termux ships APKs for these architectures:

| Architecture | Typical devices | APK variant name |
|---|---|---|
| `aarch64` (ARM 64-bit) | Most phones sold since ~2017 | `arm64` / `aarch64` |
| `arm` (ARM 32-bit) | Older or budget devices | `arm` |
| `x86_64` | Some tablets, Chromebooks, emulators | `x86_64` |
| `i686` (32-bit x86) | Rare, older devices | `x86` |

Check your architecture:

```bash
uname -m
```

Run this inside Termux after installing, or check **Settings → About
phone → Processor** before installing. Most modern phones report
`aarch64`.

A *universal* APK (the only kind [F-Droid](../glossary.md#f-droid-and-github-releases) publishes) works on all of
these architectures at the cost of a larger download.

### Minimum and recommended requirements

| Item | Minimum | Recommended |
|---|---|---|
| Android version | 7.0 | 10 or newer, current security updates |
| Architecture | 32-bit ARM | 64-bit ARM (`aarch64`) |
| Free storage | Enough for the APK plus packages (~200 MB to start) | Several GB if you plan to compile code or store projects |
| Network | Any working internet connection for package downloads | Stable connection; mirrors can fail during maintenance |

| ❌ Don't | ✅ Do |
|---|---|
| Install Termux on Android 5/6 and expect package updates | Use Android 7.0 or newer — that is the official minimum for current releases |
| Grab any APK that looks right | Match the APK to your CPU type (check `uname -m` or Settings → About phone first) |

### Known Android limitations

1. **Phantom-process killing (Android 12+).** Android kills background
   processes that use excessive CPU. You may see
   `[Process complete (signal 9) - press Enter]` in the terminal without
   exiting yourself. This affects long compilations and downloads.
   See [termux-app issue #2366](https://github.com/termux/termux-app/issues/2366).
2. **Battery optimization.** Some manufacturers additionally restrict
   background activity; see [dontkillmyapp.com](https://dontkillmyapp.com/)
   for device-specific settings.
3. **No real [root](../glossary.md#root) or system-wide access** by default. Termux operates
   inside its app sandbox.
4. **No `sudo`.** You are already an unprivileged user inside the app;
   running `apt` as root is restricted to protect Android's `/data`
   partition.

### Tested configurations

This documentation is written and reviewed against official Termux
documentation and repositories. **Commands in this guide have not been
tested on a physical Android device as part of this documentation
build.** If a command behaves differently on your device, please open an
issue or pull request with your Android version, architecture, and
output.

## Procedure — check your device before installing

1. Open **Settings → About phone**.
2. Note the **Android version** — it must be 7.0 or higher.
3. Note the **processor** information — prefer a 64-bit device.
4. Check free storage under **Settings → Storage**.
5. Continue to [Installation](../03-installation/README.md).

## Verification

After installing Termux, confirm the environment:

```bash
uname -r    # kernel release
uname -m    # architecture
```

Both commands should succeed and print information matching what you
recorded above.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Check your device two ways — before and after installing:

1. On the phone: **Settings → About phone** — note the Android version
   (must be 7.0 or higher) and the processor information.
2. Inside Termux:

```bash
uname -m
uname -r
```

You should see your architecture (most modern phones report
`aarch64`) and a kernel release string. If `uname -m` disagrees with
what Settings reports, download the APK variant that matches the
actual value.

</details>

## Common errors

| Symptom | Likely cause |
|---|---|
| `INSTALL_FAILED_NO_MATCHING_ABSTRACTIONS` / APK incompatible | Wrong architecture APK — download the correct variant or the universal APK |
| App installs but `pkg` fails with repository errors | Old app build or wrong source mix — see [Installation](../03-installation/README.md) |
| Processes killed with `signal 9` | Android 12+ phantom-process limits — see above |

## Security considerations

- Only grant storage permission when you understand what it exposes.
- Do not disable Android security features broadly to make Termux work;
  change only the specific setting required.

## References

- [termux-app README — installation and compatibility](https://github.com/termux/termux-app#installation)
- [Termux FAQ](https://wiki.termux.dev/wiki/FAQ)
- [dontkillmyapp.com](https://dontkillmyapp.com/)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Installing on Android 5 or 6 and expecting package updates** → use Android 7.0+ instead — package support for 5/6 was dropped on 2020-01-01.
> - **Downloading an APK that does not match your CPU type** → check `uname -m` (or Settings → About phone) first — a mismatched APK fails to install.
> - **Assuming the compatibility tables guarantee your device** → still check the manufacturer's battery settings — OEM process management varies and can kill Termux jobs.
> - **Reaching for `sudo` when something is restricted** → you are already an unprivileged user inside the app — Termux has no `sudo` by design.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `uname -m` | print your device's CPU architecture |
| `uname -r` | print the kernel release |
| `pkg` | Termux package command — fails if the app build or source mix is wrong |
| `apt` | underlying package tool; cannot be run as root inside Termux |
| `sudo` | not available in Termux — there is nothing to escalate to |

[← Previous guide](../01-introduction/README.md) | [Back to contents](../README.md) | [Next guide →](../03-installation/README.md)
