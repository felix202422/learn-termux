# 🎨 14. Customization

> [!NOTE]
> **⏱ 60-second summary:** Termux is your terminal — this chapter shows
> how to make it yours: prompt, aliases and `PATH` in `~/.bashrc`, the
> extra-keys row and fullscreen in `termux.properties`, colors and fonts
> via Termux:Styling, optional Zsh with Oh My Zsh, and home-screen
> shortcuts with Termux:Widget. You will finish by keeping every config
> in a dotfiles git repo — without leaking secrets.

## Overview

Termux is your terminal — make it yours. This chapter covers the layers
of customization, from [shell](../glossary.md#shell) behavior
(`~/.bashrc`) to the app itself (`~/.termux/termux.properties`), colors
and fonts via the official Termux:Styling add-on, an optional Zsh + Oh
My Zsh setup, home-screen shortcuts with Termux:Widget, and how to keep
all of it in a dotfiles repository without leaking secrets.

## Objectives

After this chapter you will be able to:

- Customize your prompt, aliases, and `PATH` in `~/.bashrc`.
- Configure Termux's extra-keys row, fullscreen mode, and bell behavior
  through `termux.properties`.
- Apply color schemes and fonts with Termux:Styling.
- Optionally install Zsh with Oh My Zsh.
- Launch scripts from the home screen with Termux:Widget.
- Track configuration in git — safely, without secrets.

## Requirements

- Completed [Initial configuration](../04-initial-configuration/README.md).
- Completed [Git and GitHub](../08-git-and-github/README.md).
- `pkg install git` (for dotfiles) and `pkg install curl` (for the
  optional Oh My Zsh installer).
- Optional add-ons (Termux:Styling, Termux:Widget) installed from the
  **same source** as Termux (both from F-Droid, or both from GitHub).

## Concepts

### Where configuration lives

| File or directory | Configures |
|---|---|
| `~/.bashrc` | Prompt, aliases, functions, `PATH` for every Bash session |
| `~/.termux/termux.properties` | The Termux *app*: extra keys, fullscreen, bell, cursor |
| `~/.termux/colors.properties` | Color scheme (normally written by Termux:Styling) |
| `~/.termux/font.ttf` | Terminal font (normally written by Termux:Styling) |
| `~/.zshrc` | Zsh configuration (only if you switch shells) |
| `~/.shortcuts/` | Scripts exposed to the home screen (Termux:Widget) |

Apply shell changes with `source ~/.bashrc` (or open a new session).
Apply app changes with `termux-reload-settings`.

## Procedure

### 1. Prompt, aliases, and PATH in `~/.bashrc`

```bash
nano ~/.bashrc
```

Append something like:

```bash
# Prompt: user@host:directory$  (with colors)
PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '

# Shortcuts
alias ll='ls -l'
alias la='ls -A'
alias ..='cd ..'
alias grep='grep --color=auto'

# Extra tool locations
export PATH="$HOME/scripts:$PATH"
```

Then reload:

```bash
source ~/.bashrc      # apply in the current session
```

Termux ships sensible defaults — keep them and add your changes below,
so an upgrade doesn't fight your edits.

| ❌ Don't | ✅ Do |
|---|---|
| Edit `~/.bashrc` and assume the change applied | Run `source ~/.bashrc` or open a new session — config loads only at shell startup |

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Add `alias gs="git status"` to `~/.bashrc`, run `source ~/.bashrc`, then
type `gs`. Expect `type gs` to report it is aliased, and the alias to
disappear again if you delete the line and reload — nothing else in
your setup should change.

</details>

### 2. The extra-keys row, fullscreen, and bell

Create `~/.termux/termux.properties`:

```bash
mkdir -p ~/.termux
nano ~/.termux/termux.properties
```

Verified properties (names are exact — check the wiki if in doubt):

```properties
# Two rows of keys above the keyboard (JSON array of rows)
extra-keys = [ \
  ['ESC','/','-','HOME','UP','END','PGUP'], \
  ['TAB','CTRL','ALT','LEFT','DOWN','RIGHT','PGDN'] \
]

extra-keys-style = default          # default | arrows-only | arrows-all | all | none
fullscreen = true                   # hide Android status/navigation bars
use-fullscreen-workaround = true    # if fullscreen glitches on your Android version
bell-character = vibrate            # vibrate | beep | ignore
back-key = escape                   # Android back button sends ESC instead of Back
terminal-cursor-style = underline   # block | underline | bar
terminal-cursor-blink-rate = 600    # milliseconds
hide-soft-keyboard-on-startup = true
```

Apply without restarting Termux:

```bash
termux-reload-settings      # reload termux.properties immediately
```

Note the built-in touch shortcuts: **Volume Down = Ctrl** (e.g.
Volume Down + L to clear the screen), **Volume Up = Esc**. The
`extra-keys` row exists because touch keyboards lack ESC/CTRL/ALT.

### 3. Colors and fonts (Termux:Styling)

Install the official **Termux:Styling** add-on from F-Droid (or the
same source as your Termux app), then in Termux:

1. Long-press anywhere on the terminal.
2. Tap **More…** → **Style**.
3. Choose **CHOOSE COLOR** or **CHOOSE FONT**.

Selections are written to `~/.termux/colors.properties` and
`~/.termux/font.ttf`. Powerline-ready fonts are included. Keep the
add-on's source identical to Termux's — mismatched signing keys mean
the add-on cannot modify Termux's files.

### 4. Optional: Zsh with Oh My Zsh

```bash
pkg install zsh git curl          # shell, repository client, installer downloader
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
chsh -s zsh                      # make Zsh your default shell (from termux-tools)
```

The installer clones Oh My Zsh to `~/.oh-my-zsh` and creates `~/.zshrc`.
Set a theme there (`ZSH_THEME="robbyrussell"`), add plugins under
`plugins=(...)`, then `source ~/.zshrc`. To go back:
`chsh -s bash`. This is entirely optional — Bash works fine.

### 5. Home-screen shortcuts (Termux:Widget)

Install the official **Termux:Widget** add-on, then:

```bash
mkdir -p ~/.shortcuts/tasks
nano ~/.shortcuts/backup-now      # create a shortcut script
chmod +x ~/.shortcuts/backup-now  # the widget only lists executable files
```

- Scripts in `~/.shortcuts/` open a visible terminal session when tapped.
- Scripts in `~/.shortcuts/tasks/` run silently in the background
  (a toast notification shows it ran).

Add the Termux widget to your home screen and your scripts appear as
tappable entries. This is a launcher, not a scheduler — for timers use
`termux-job-scheduler` ([Shell scripting](../13-shell-scripting/README.md)).

### 6. Keep dotfiles in git

```bash
mkdir -p ~/dotfiles && cd ~/dotfiles
git init
cp ~/.bashrc .                       # copy (don't move) configs into the repo
cp ~/.termux/termux.properties . 2>/dev/null || true
git add .bashrc termux.properties
git commit -m "Initial dotfiles"
git remote add origin git@github.com:you/dotfiles.git
git push -u origin main
```

Link them back into place with [symlinks](../glossary.md#symlink) so
the repo stays the source of truth:

```bash
ln -sf ~/dotfiles/.bashrc ~/.bashrc
```

## Verification

```bash
echo "$PS1"                       # your custom prompt is set
type ll                           # alias resolves (prints "ll is aliased to ...")
grep -E '^(extra-keys|fullscreen|bell-character)' ~/.termux/termux.properties
termux-reload-settings            # exits silently; extra-keys row updates live
zsh --version                     # if you took the optional step
ls -l ~/.shortcuts                # shortcuts exist and are executable (after Widget setup)
cd ~/dotfiles && git status       # clean tree = configs committed
```

## Practical example

One session, end to end:

```bash
mkdir -p ~/.termux ~/scripts
printf 'alias gs="git status"\n' >> ~/.bashrc
echo 'bell-character = ignore' > ~/.termux/termux.properties
source ~/.bashrc && termux-reload-settings
gs            # should now run: git status (inside a git repo) or report "not a git repository"
```

You have just changed shell behavior *and* app behavior, and can undo
both by editing the same two files.

## Common errors

| Symptom | Cause and fix |
|---|---|
| Edits to `~/.bashrc` have no effect | Not reloaded — run `source ~/.bashrc` or open a new session |
| `termux.properties` changes ignored | Syntax error or typo in the property name — check spacing, then `termux-reload-settings`; restart Termux if needed |
| Extra-keys row disappeared | `extra-keys = []` hides it — restore a valid JSON row array |
| Styling add-on does nothing | Add-on and Termux installed from different sources (signature mismatch) — reinstall both from the same store |
| `chsh: ...` or shell doesn't change | Use `chsh -s zsh` from termux-tools; or start Zsh manually with `exec zsh` |
| Widget shows no scripts | Missing `chmod +x`, wrong directory, or add-on not installed — check `ls -l ~/.shortcuts` |
| Prompt shows escape codes like `[1;32m` | Terminal doesn't understand them — use `\[\e[...\m\]` wrappers correctly in PS1 |

## Troubleshooting

1. Change one thing at a time and reload — easier to bisect than a
   fully rewritten `.bashrc`.
2. Broken prompt? Start a clean shell: `env -i bash --noprofile
   --norc` then edit `~/.bashrc` again.
3. Property not applying? Compare against the
   [Terminal settings wiki page](https://wiki.termux.dev/wiki/Terminal_Settings)
   — property names are case- and spelling-sensitive.
4. Add-on problems: confirm both apps come from the same source and
   are updated together.

## Security considerations

- **Never commit secrets to dotfiles**: no API tokens, passwords,
  `~/.ssh/id_*` private keys, or `.env` files. Assume every public
  repository is read by everyone.
- Audit before pushing: `git diff --cached` and
  `grep -riE '(token|password|secret|BEGIN .*PRIVATE KEY)' .`
- Scripts in `~/.shortcuts/` run with your full Termux permissions —
  treat them like any other executable code.
- Custom prompts or themes installed via `curl | sh` run arbitrary
  code; prefer cloning a repository and reading the installer first.

> [!NOTE]
> These commands were verified against official Termux documentation,
> not tested on a physical Android device in this documentation build.

## References

- [Termux project](https://termux.dev/)
- [Termux Wiki (terminal settings and properties)](https://wiki.termux.dev/wiki/Terminal_Settings)
- [termux/termux-styling](https://github.com/termux/termux-styling)
- [termux/termux-widget](https://github.com/termux/termux-widget)
- [termux/termux-tools (`termux-reload-settings`)](https://github.com/termux/termux-tools)
- [Oh My Zsh](https://ohmyz.sh/)

> [!WARNING]
> **❌ Common mistakes**
>
> - **Editing `~/.bashrc` without reloading** → run `source ~/.bashrc`
>   — config files load only at shell startup.
> - **Typos or wrong casing in `termux.properties`** → check exact
>   property names against the wiki, then `termux-reload-settings` —
>   names are case-sensitive and silently ignored otherwise.
> - **Mixing add-on and Termux sources** → install both from the same
>   store — mismatched signatures stop Styling/Widget from working.
> - **Committing secrets with your dotfiles** → audit with
>   `git diff --cached` first — public repos are read by everyone.
> - **Expecting Termux:Widget to run things on a timer** → use
>   `termux-job-scheduler` — the widget is a launcher, not a scheduler.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `source ~/.bashrc` | Reload shell config in the current session |
| `nano ~/.bashrc` | Edit prompt, aliases, functions, `PATH` |
| `nano ~/.termux/termux.properties` | Edit the app's extra-keys, fullscreen, bell |
| `termux-reload-settings` | Apply `termux.properties` without restarting Termux |
| `type ll` | Confirm an alias resolves |
| `pkg install zsh git curl` | Install Zsh and the Oh My Zsh prerequisites |
| `chsh -s zsh` | Make Zsh the default shell (`chsh -s bash` to revert) |
| `mkdir -p ~/.shortcuts/tasks` | Create Termux:Widget shortcut folders |
| `chmod +x ~/.shortcuts/backup-now` | Make a shortcut script visible to the widget |
| `ln -sf ~/dotfiles/.bashrc ~/.bashrc` | Link a tracked dotfile back into place |
| `git diff --cached` | Audit staged changes before pushing dotfiles |

[← Previous guide](../13-shell-scripting/README.md) | [Back to contents](../README.md) | [Next guide →](../15-advanced-workflows/README.md)
