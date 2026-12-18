# PHP and Composer on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

PHP is the classic server-side scripting language, and Composer is its
standard dependency manager. Termux packages both (`php`, `composer`).
**Use cases:** learning backend web development, maintaining or
porting existing PHP applications, building small dynamic sites, and
practising SQL together with [databases](../09-databases/README.md).

## Objectives

- Install PHP and Composer and verify both.
- Run PHP scripts from the CLI and through the built-in web server.
- Manage project dependencies with Composer.
- Update and remove the environment.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- Optional: a database from chapter 09 if your app needs one.

## Concepts

- `php` provides the interpreter, CLI and the built-in development
  server (`php -S`).
- `composer` is a separate package (it depends on `php`); it installs
  libraries into `vendor/` per project — never globally.
- PHP configuration lives in `$PREFIX/etc/php.ini` (the package's
  config directory), not `/etc/php`.

## Procedure

### 1. Installation

```bash
pkg install php
pkg install composer
```

Look for extra PHP components (FPM, extensions) with `pkg search php`
rather than assuming desktop package names.

### 2. Version verification

```bash
php --version     # prints "PHP 8.x.x ..." (varies by Termux release)
composer --version # prints "Composer 2.x.x ..." (varies by release)
```

### 3. Initial configuration

```bash
php -i | grep -i "Loaded Configuration File"   # shows the active php.ini
composer config -g --list                       # inspect global Composer settings
```

Keep Composer's global configuration minimal; project settings belong in
`composer.json`.

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-php
cd ~/projects/hello-php
nano index.php
```

```php
<?php
declare(strict_types=1);

$page = ['title' => 'Hello from PHP on Termux'];
$items = ['Python', 'Node.js', 'PHP'];

header('Content-Type: text/html; charset=utf-8');
?>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title><?= htmlspecialchars($page['title']) ?></title>
</head>
<body>
  <h1><?= htmlspecialchars($page['title']) ?></h1>
  <ul>
    <?php foreach ($items as $item): ?>
      <li><?= htmlspecialchars($item) ?></li>
    <?php endforeach; ?>
  </ul>
  <p>PHP <?= PHP_VERSION ?> running on Android.</p>
</body>
</html>
```

### 5. Running the practical example

CLI first (no server needed):

```bash
php -r 'echo "PHP works\n";'    # one-liner sanity check
```

Then the built-in development server:

```bash
php -S 127.0.0.1:8080 -t .     # serves the current directory
```

In another Termux session:

```bash
curl http://127.0.0.1:8080/     # returns the HTML page
```

Stop the server with `Ctrl+C`. Use `127.0.0.1` unless you deliberately
want other devices to reach the server.

A Composer example:

```bash
composer init --name=you/hello-php --no-interaction
composer require monolog/monolog    # adds vendor/ and composer.lock
composer show                       # lists installed dependencies
```

Exact output text varies with installed versions.

## Updating and removing the environment

```bash
pkg upgrade php composer      # update both through pkg
composer self-update          # Composer's own updater (package build permitting)
pkg uninstall composer        # remove Composer, keep PHP
pkg uninstall php             # remove PHP too (breaks Composer and your apps)
```

Prefer `pkg upgrade` for both: Termux builds them together and pins
compatible versions.

## Common errors

| Symptom | Fix |
|---|---|
| `php: command not found` | `pkg install php`, then open a new session |
| `composer: command not found` | `pkg install composer` |
| `Class "..." not found` at runtime | Dependencies missing — run `composer install` in the project directory |
| `Unable to write ... vendor/` | You are in the wrong directory, or storage is full (`df -h ~`) |
| `Address already in use` for `php -S` | Another process holds the port — pick a different port, e.g. `php -S 127.0.0.1:8081` |
| Page loads but extensions missing (`Call to undefined function ...`) | Find the extension with `pkg search php-` and install the Termux package for it |
| Build killed with `[Process completed (signal 9) - press Enter]` | Android stopped a long-running process — keep Termux foregrounded or use `termux-wake-lock` |

## Troubleshooting

1. `php -v` and `command -v php composer` — confirm both binaries resolve
   inside `$PREFIX/bin`.
2. `php -m` — list loaded extensions before hunting for a missing one.
3. `composer diagnose` — checks common Composer configuration problems.
4. If the built-in server cannot bind, confirm nothing else uses the
   port: `pkg install net-tools` is unnecessary; `curl -v` to the port
   usually tells you enough.

## Known limitations on Android

- No root/`sudo`; PHP runs as your Termux user with no Apache/nginx
  system service out of the box (the built-in server is for development).
- Desktop-only extensions or SAPIs may be absent — verify with `pkg
  search php` instead of assuming a Debian package name works.
- Long-running PHP-FPM/nginx setups are possible in principle but are
  subject to Android's background process killing (see chapter README);
  for learning and development, use `php -S`.
- GUI tooling (desktop IDEs, Xdebug browser tooling that expects a
  desktop IDE) is limited to what a terminal + browser workflow allows.
- The interpreter itself is fully native and works normally on Android.

## Security considerations

- Never expose a development server to untrusted networks; bind to
  `127.0.0.1`.
- Run `composer audit` and keep dependencies updated.
- Escape output (`htmlspecialchars`) and validate input — the usual PHP
  rules apply on any platform.
- Review `composer.json` scripts: Composer can execute code on install.

## References

- [Development Environments — PHP (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [PHP documentation](https://www.php.net/manual/en/)
- [Composer documentation](https://getcomposer.org/doc/)

---

[? Chapter overview](README.md)

