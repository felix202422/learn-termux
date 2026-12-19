# Learn Termux

<p align="center">
  <img src="assets/images/termux-banner.png" alt="Learn Termux visual banner" width="100%">
</p>

<p align="center">
  <strong>Turn your Android phone into a practical Linux learning environment.</strong>
</p>

<p align="center">
  <a href="https://github.com/felix202422/learn-termux/actions/workflows/markdown-links.yml"><img src="https://github.com/felix202422/learn-termux/actions/workflows/markdown-links.yml/badge.svg" alt="Markdown links"></a>
  <a href="https://github.com/felix202422/learn-termux/blob/main/LICENSE"><img src="https://img.shields.io/github/license/felix202422/learn-termux" alt="License"></a>
  <a href="https://github.com/felix202422/learn-termux/commits/main"><img src="https://img.shields.io/github/last-commit/felix202422/learn-termux" alt="Last commit"></a>
</p>

A practical, beginner-friendly guide to installing, configuring, and using [Termux](https://termux.dev/) on Android. Learn Linux fundamentals, programming, Git, automation, and responsible system administration directly from your phone.

## Contents

- [Who this guide is for](#who-this-guide-is-for)
- [What is Termux?](#what-is-termux)
- [Learning path](#learning-path)
- [Installation checklist](#installation-checklist)
- [Quick start](#quick-start)
- [Guide](#guide)
- [Glossary](docs/glossary.md)
- [Prerequisites](#prerequisites)
- [Visual examples](#visual-examples)
- [Official resources](#official-resources)
- [Compatibility note](#compatibility-note)
- [Contributing](#contributing)
- [License](#license)

## Who this guide is for

| Audience | How to use this repository |
|---|---|
| **Beginners** new to Linux | Follow chapters 1–6 in order, then pick a project from chapter 17 |
| **Developers** who want a phone-based workspace | Chapters 3–4, then 7–9 and 15 |
| **Learners** interested in networking and security | Chapters 10–11 (authorized testing only) |
| **Administrators** maintaining an existing install | Chapters 12 and 16 |

No prior Linux experience is required. Every chapter states its
prerequisites and links to the previous one.

## What is Termux?

Termux is an open-source terminal emulator and Linux environment for
Android. It provides a shell and a package ecosystem without requiring
root access. It is useful for learning command-line skills, writing
code, managing files, connecting to remote servers, and running local
development tools.

Start with the [Introduction](docs/01-introduction/README.md) for how it
works, and [Requirements and compatibility](docs/02-requirements-and-compatibility/README.md)
to check that your device is supported.

## Learning path

The recommended path is to start with installation and shell basics, then move into programming, GitHub, local servers, and automation.

```mermaid
flowchart LR
    A[Install Termux] --> B[First-time setup]
    B --> C[Learn shell commands]
    C --> D[Install Python and Git]
    D --> E[Clone a GitHub repository]
    E --> F[Run a local web server]
    F --> G[Automate a backup]
    G --> H[Build and share a project]
```

A downloadable PNG version is available at [assets/images/learning-path.png](assets/images/learning-path.png),
and the editable source at [assets/learning-path.mmd](assets/learning-path.mmd).

Per-level study routes are listed in the
[documentation index](docs/README.md#suggested-path-by-experience-level):

<img src="assets/images/card-beginner.svg" alt="Beginner — never used Linux before" width="26%">
<img src="assets/images/card-developer.svg" alt="Developer — build and ship from your phone" width="26%">
<img src="assets/images/card-advanced.svg" alt="Advanced — automation, servers, hardening" width="26%">

## Installation checklist

Use this checklist as you work through the guide:

- [ ] Confirm your Android version is 7.0 or newer
- [ ] Download Termux from an official source
- [ ] Open Termux successfully
- [ ] Update packages
- [ ] Enable storage access
- [ ] Install Git and Python
- [ ] Run your first Python program
- [ ] Clone a GitHub repository
- [ ] Complete one practical project
- [ ] Set up a backup

## Quick start

After installing Termux, open it and run:

```bash
pkg update && pkg upgrade
termux-setup-storage
pkg install git python nano curl wget
```

Verify the installation:

```bash
python --version
git --version
```

Then continue with
[Initial configuration](docs/04-initial-configuration/README.md).

## Guide

Browse the full chapter index in [docs/README.md](docs/README.md).

| # | Guide | Outcome | ⏱ |
|---|---|---|---|
| 📘 1 | [Introduction](docs/01-introduction/README.md) | Understand what Termux is and how it works | 3 min |
| 📱 2 | [Requirements and compatibility](docs/02-requirements-and-compatibility/README.md) | Check your device before installing | 4 min |
| 📥 3 | [Installation](docs/03-installation/README.md) | Install safely from a trusted source | 5 min |
| ⚙️ 4 | [Initial configuration](docs/04-initial-configuration/README.md) | Configure packages and storage | 2 min |
| 🐧 5 | [Linux fundamentals](docs/05-linux-fundamentals/README.md) | Navigate and manage files | 4 min |
| 📦 6 | [Package management](docs/06-package-management/README.md) | Install, update, and remove packages | 5 min |
| 💻 7 | [Programming environments](docs/07-programming-environments/README.md) | Install Python, Node.js, Java, and more | 4 min |
| 🌐 8 | [Git and GitHub](docs/08-git-and-github/README.md) | Clone, commit, and push code | 1 min |
| 🗄️ 9 | [Databases](docs/09-databases/README.md) | Run a local database | 6 min |
| 📡 10 | [Networking](docs/10-networking/README.md) | Diagnose networks and transfer files | 7 min |
| 🛡️ 11 | [Cybersecurity and responsible use](docs/11-cybersecurity/README.md) | Work safely and ethically | 5 min |
| 📂 12 | [Storage and permissions](docs/12-storage-and-permissions/README.md) | Understand Android storage boundaries | 7 min |
| 📜 13 | [Shell scripting](docs/13-shell-scripting/README.md) | Automate tasks with Bash | 7 min |
| 🎨 14 | [Customization](docs/14-customization/README.md) | Tune the shell and appearance | 7 min |
| 🚀 15 | [Advanced workflows](docs/15-advanced-workflows/README.md) | Combine tools into real pipelines | 8 min |
| 🔧 16 | [Maintenance and troubleshooting](docs/16-maintenance-and-troubleshooting/README.md) | Recover from common failures | 5 min |
| 🧰 17 | [Practical projects](docs/17-practical-projects/README.md) | Build complete examples | 2 min |

Unclear where to start? Open the [glossary](docs/glossary.md) for plain-language
definitions of every Termux and Linux term used in this guide.

## Prerequisites

- An Android device running **Android 7.0 or newer** (64-bit ARM
  recommended) — details in
  [chapter 2](docs/02-requirements-and-compatibility/README.md).
- An internet connection for downloading packages.
- No root, no prior Linux knowledge, and no paid tools required.

## Visual examples

Add your own privacy-safe phone screenshots to the [screenshots folder](assets/images/screenshots/). Screenshots should show the expected result of each major step without exposing credentials or personal data.

## Official resources

- [Termux project](https://termux.dev/)
- [Termux wiki](https://wiki.termux.dev/)
- [Termux application repository](https://github.com/termux/termux-app)
- [Termux packages](https://github.com/termux/termux-packages)
- [F-Droid Termux page](https://f-droid.org/packages/com.termux/)
- [Termux GitHub releases](https://github.com/termux/termux-app/releases)

## Compatibility note

This guide is for Android. Termux installation methods, package availability, and Android background-process behavior can change. Check the official Termux project when something differs from this guide. Do not mix the main Termux app or add-ons from different installation sources.

Commands in this repository are verified against official Termux
documentation; unless stated otherwise they have **not** been tested on
a physical Android device in this documentation build. Corrections are
welcome.

> Last reviewed: December 2026

## Contributing

Found an error or want to add a tutorial? Please read [CONTRIBUTING.md](CONTRIBUTING.md) first — it includes the tutorial structure and technical-accuracy rules for new chapters.

## License

This project is released under the [MIT License](LICENSE).
