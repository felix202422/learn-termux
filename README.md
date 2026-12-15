# Learn Termux

A practical, beginner-friendly guide to installing, configuring, and using [Termux](https://termux.dev/) on Android. Learn Linux fundamentals, programming, Git, automation, and responsible system administration directly from your phone.

[![Markdown links](https://github.com/felix202422/learn-termux/actions/workflows/markdown-links.yml/badge.svg)](https://github.com/felix202422/learn-termux/actions/workflows/markdown-links.yml)

## What is Termux?

Termux is an open-source terminal emulator and Linux environment for Android. It provides a shell and a package ecosystem without requiring root access. It is useful for learning command-line skills, writing code, managing files, connecting to remote servers, and running local development tools.

## What you will learn

- Install Termux from a trusted source
- Perform the first-time setup
- Manage packages and storage permissions
- Use common Linux commands
- Install Python, Node.js, Git, OpenSSH, and editors
- Clone and manage GitHub repositories
- Run a local development server
- Automate backups and repetitive tasks
- Use Termux add-ons responsibly
- Practice cybersecurity only in authorized environments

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

1. [Install Termux](docs/01-installation.md)
2. [First-time setup](docs/02-first-setup.md)
3. [Essential commands](docs/03-essential-commands.md)
4. [Programming tools](docs/04-programming-tools.md)
5. [Git and GitHub](docs/05-git-and-github.md)
6. [Practical projects](docs/06-practical-projects.md)
7. [Troubleshooting](docs/07-troubleshooting.md)
8. [Security and responsible use](docs/08-security-and-responsible-use.md)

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
