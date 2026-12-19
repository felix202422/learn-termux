# 📥 3. Installing Termux

> [!NOTE]
> **⏱ 60-second summary:** This chapter shows you where to download
> Termux safely, how to pick the right APK variant, and how to keep the
> app and its packages updated without mixing distribution sources.
> Getting the source choice right prevents the signature conflicts and
> broken installs that plague beginners.

## Overview

This chapter covers where to get Termux, which distribution channel to
choose, how updates and versions work, and how to verify or repair an
installation.

## Objectives

After this chapter you will be able to:

- Choose an official installation source and understand the trade-offs.
- Download the correct APK variant for your device.
- Verify the installation and keep the app updated.
- Migrate between sources safely without losing data.

## Requirements

- Completed [Requirements and compatibility](../02-requirements-and-compatibility/README.md)
  (Android 7.0+, known [architecture](../glossary.md#android-architecture-arm64-arm-x86_64)).
- Permission to install apps from your chosen source.

## Concepts

### Official distribution channels

| Source | Versions | APK variants | Update timing | Notes |
|---|---|---|---|---|
| [F-Droid](https://f-droid.org/en/packages/com.termux/) | Current stable | Universal only (~180 MB) | Days to a week or more *after* GitHub | Published by F-Droid, not the Termux maintainers. You do **not** need to install the F-Droid app first — download the APK directly from the page. |
| [GitHub Releases](https://github.com/termux/termux-app/releases) | Current stable (v0.118.0+) | Universal and architecture-specific (~120 MB) | Immediate | The canonical release channel. Note: these APKs are signed with a widely shared *test key*, so only download them from `github.com/termux/termux-app` itself — never from mirrors, Telegram, or third-party sites. |
| Google Play | Experimental branch | Varies | Separate track | A reduced-functionality build for Android 11+ from a different repository. The official recommendation is to use [F-Droid](../glossary.md#f-droid-and-github-releases) or GitHub instead. |
| Any other APK site | Unknown | Unknown | Unknown | **Not recommended.** Builds may be tampered with or incompatible. |

| ❌ Don't | ✅ Do |
|---|---|
| Install the Play Store build (reduced functionality, separate track) | Install from [F-Droid](../glossary.md#f-droid-and-github-releases) or GitHub Releases — the two channels the maintainers recommend |
| Download Termux APKs from mirrors, Telegram, or third-party sites | Download from `f-droid.org` or `github.com/termux/termux-app` directly — GitHub builds use a widely shared test key |

> [!WARNING]
> **Rule: never mix sources.** The Termux app and its add-ons (Termux:API,
> Termux:Styling, and others) share a common Android identity and must be
> signed with the same key. Mixing F-Droid and GitHub builds produces
> errors such as `INSTALL_FAILED_UPDATE_INCOMPATIBLE` or
> `signatures do not match previously installed version`. If you switch
> sources, uninstall **all** Termux apps first (back up your data — see
> [Migration](#migration-between-sources)).

### The app and its packages are separate

- **App updates** arrive through your installation source (F-Droid page,
  GitHub releases) as new APKs.
- **Package updates** arrive inside Termux with
  [`pkg upgrade`](../06-package-management/README.md).
- The app ships a *bootstrap* (minimal package set). After installing,
  always run `pkg update && pkg upgrade` to bring it fully up to date.

### APK versioning

Termux uses standard Android versioning: `major.minor.patch` (for
example `0.118.3`). Higher version codes install over older ones — but
only if the signature matches, which is why sources cannot be mixed.

## Installation steps

1. Open the official page for your chosen source:
   - F-Droid: [f-droid.org/packages/com.termux](https://f-droid.org/en/packages/com.termux/)
   - GitHub: [github.com/termux/termux-app/releases](https://github.com/termux/termux-app/releases)
2. Download the current release. On GitHub, expand the release's
   **Assets** section and pick:
   - the **universal** APK for simplicity, or
   - the APK matching your architecture (for Android 7+ choose the
     `apt-android-7` variant).
3. Open the downloaded APK. If Android asks for permission to install
   from that source (browser, file manager, F-Droid), enable it only for
   that source, then confirm the install.
4. Open Termux.
5. Update the base system immediately:

   ```bash
   pkg update && pkg upgrade
   ```

6. Continue with [Initial configuration](../04-initial-configuration/README.md).

## Verification

```bash
pkg --version     # package manager responds
termux-info       # Termux environment summary
```

If both commands print output, the app and its package system are
working. `termux-info` shows your architecture, Android version, and
installed repositories — useful when reporting problems.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Right after installing, run the verification and inspect what
`termux-info` reports:

```bash
pkg --version
termux-info
```

You should see a version number from `pkg`, and `termux-info` should
list your architecture, the Android version, and the configured
repositories. Note these down — they are exactly what you need when
reporting a problem.

</details>

## Updating Termux

| What | How | When |
|---|---|---|
| Packages | `pkg update && pkg upgrade` inside Termux | At least weekly |
| The app itself | Download and install the newer APK from the *same* source, over the existing app | When a new release is announced |
| Add-on apps | Update all Termux apps from the same source together | Along with the app |

You can check the app version in the release notes or via
`termux-info`.

## Migration between sources

To move (for example) from F-Droid to GitHub builds:

1. Back up your data first — see
   [Maintenance and troubleshooting](../16-maintenance-and-troubleshooting/README.md#backing-up-termux).
2. Uninstall **every** Termux app and plugin from the device
   (Settings → Apps → search "Termux").
3. Install the new APKs — all from the new source.
4. Restore your backup.

Skipping step 2 causes signature-conflict errors.

## Common errors

| Error | Cause and fix |
|---|---|
| `INSTALL_FAILED_UPDATE_INCOMPATIBLE` or `signatures do not match` | Existing install from another source — uninstall all Termux apps first, then install from one source only |
| `App not installed` | Corrupt or wrong-architecture APK — re-download the correct variant |
| `pkg update` fails with repository errors after installing | Run `pkg upgrade` once; if repositories are unreachable, see [Maintenance and troubleshooting](../16-maintenance-and-troubleshooting/README.md) |
| `pkg: command not found` right after install | Bootstrap failed — close the app completely, reopen it; if it persists, reinstall the APK |

## Troubleshooting

- **Reinstall cleanly:** uninstall all Termux apps, reinstall the APK
  from your chosen source, and restore your backup.
- **Do not** install a second copy of Termux from another store over the
  existing one; Android will refuse or damage the installation.

## Security considerations

- Download APKs only from the two official channels listed above.
- GitHub builds use a publicly shared test key: a malicious third party
  could technically sign an update with it. That is precisely why you
  must only ever update from `github.com/termux/termux-app` directly.
- Review the Android install permission you grant and remove it from
  sources you no longer use.

## References

- [termux-app README — Installation](https://github.com/termux/termux-app#installation)
- [termux-app releases](https://github.com/termux/termux-app/releases)
- [F-Droid: Termux](https://f-droid.org/en/packages/com.termux/)
- [Backing up Termux (Termux Wiki)](https://wiki.termux.dev/wiki/Backing_up_Termux)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Installing from two different sources over time** → uninstall *all* Termux apps first, then install everything from one source — mixed signing keys cause `INSTALL_FAILED_UPDATE_INCOMPATIBLE`.
> - **Updating the app with `pkg upgrade`** → download the newer APK from your original source instead — packages and the app update through different channels.
> - **Skipping the backup before migrating** → back up your data before uninstalling — removing the apps deletes everything inside them.
> - **Downloading a random mirror of the GitHub APK** → get it from `github.com/termux/termux-app` only — the shared test key means mirrors could serve tampered builds.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `pkg update` | refresh the package lists |
| `pkg upgrade` | install all available package updates |
| `pkg update && pkg upgrade` | do both — run this right after a fresh install |
| `pkg --version` | confirm the package manager responds |
| `termux-info` | show architecture, Android version, and configured repositories |

[← Previous guide](../02-requirements-and-compatibility/README.md) | [Back to contents](../README.md) | [Next guide →](../04-initial-configuration/README.md)
