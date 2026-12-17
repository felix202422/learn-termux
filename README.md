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
  <a href="https://github.com/felix202422/learn-termux/stargazers"><img src="https://img.shields.io/github/stars/felix202422/learn-termux" alt="Stars"></a>
</p>

A practical, beginner-friendly guide to installing, configuring, and using [Termux](https://termux.dev/) on Android. Learn Linux fundamentals, programming, Git, automation, and responsible system administration directly from your phone.

## Contents

- [What is Termux?](#what-is-termux)
- [Learning path](#learning-path)
- [Installation checklist](#installation-checklist)
- [Quick start](#quick-start)
- [Guide](#guide)
- [Official resources](#official-resources)
- [Contributing](#contributing)

## What is Termux?

Termux is an open-source terminal emulator and Linux environment for Android. It provides a shell and a package ecosystem without requiring root access. It is useful for learning command-line skills, writing code, managing files, connecting to remote servers, and running local development tools.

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

A downloadable PNG version is available at [assets/images/learning-path.png](assets/images/learning-path.png).

## Installation checklist

Use this checklist as you work through the guide:

- [ ] Download Termux from an official source
- [ ] Open Termux successfully
- [ ] Update packages
- [ ] Enable storage access
- [ ] Install Git and Python
- [ ] Run your first Python program
- [ ] Clone a GitHub repository
- [ ] Complete one practical project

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

## Guide

Browse the full chapter index in [docs/README.md](docs/README.md).

| # | Guide | Outcome |
|---|---|---|
| 1 | [Introduction](docs/01-introduction/README.md) | Understand what Termux is and how it works |
| 2 | [Requirements and compatibility](docs/02-requirements-and-compatibility/README.md) | Check your device before installing |
| 3 | [Installation](docs/03-installation/README.md) | Install safely from a trusted source |
| 4 | [Initial configuration](docs/04-initial-configuration/README.md) | Configure packages and storage |
| 5 | [Linux fundamentals](docs/05-linux-fundamentals/README.md) | Navigate and manage files |
| 6 | [Package management](docs/06-package-management/README.md) | Install, update, and remove packages |
| 7 | [Programming environments](docs/07-programming-environments/README.md) | Install Python, Node.js, Java, and more |
| 8 | [Git and GitHub](docs/08-git-and-github/README.md) | Clone, commit, and push code |
| 9 | [Databases](docs/09-databases/README.md) | Run a local database |
| 10 | [Networking](docs/10-networking/README.md) | Diagnose networks and transfer files |
| 11 | [Cybersecurity and responsible use](docs/11-cybersecurity/README.md) | Work safely and ethically |
| 12 | [Storage and permissions](docs/12-storage-and-permissions/README.md) | Understand Android storage boundaries |
| 13 | [Shell scripting](docs/13-shell-scripting/README.md) | Automate tasks with Bash |
| 14 | [Customization](docs/14-customization/README.md) | Tune the shell and appearance |
| 15 | [Advanced workflows](docs/15-advanced-workflows/README.md) | Combine tools into real pipelines |
| 16 | [Maintenance and troubleshooting](docs/16-maintenance-and-troubleshooting/README.md) | Recover from common failures |
| 17 | [Practical projects](docs/17-practical-projects/README.md) | Build complete examples |

## Visual examples

Add your own privacy-safe phone screenshots to the [screenshots folder](assets/images/screenshots/). Screenshots should show the expected result of each major step without exposing credentials or personal data.

## Official resources

- [Termux project](https://termux.dev/)
- [Termux application repository](https://github.com/termux/termux-app)
- [Termux packages](https://github.com/termux/termux-packages)
- [F-Droid Termux page](https://f-droid.org/packages/com.termux/)

## Compatibility note

This guide is for Android. Termux installation methods, package availability, and Android background-process behavior can change. Check the official Termux project when something differs from this guide. Do not mix the main Termux app or add-ons from different installation sources.

> Last reviewed: December 2026

## Contributing

Found an error or want to add a tutorial? Please read [CONTRIBUTING.md](CONTRIBUTING.md) first.

## License

This project is released under the [MIT License](LICENSE).
