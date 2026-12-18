# Ruby on Termux

> **Verification note:** These commands were verified against official
> Termux package documentation, not tested on a physical Android device in
> this documentation build.

## Overview

Ruby is a dynamic, object-oriented language famous for its elegant syntax
and the Ruby on Rails ecosystem. Termux packages it as `ruby`, including
the `gem` package manager. **Use cases:** scripts with readable syntax,
learning object-oriented programming, maintaining Rails or Sinatra apps,
and automation where shell scripting gets unwieldy.

## Objectives

- Install Ruby and confirm `ruby` and `gem` work.
- Configure gem installation behaviour.
- Write, run and package a small Ruby program.
- Update gems and remove the environment.

## Requirements

- Completed [Package management](../06-package-management/README.md).
- For gems with native extensions: `pkg install build-essential` (or at
  least `clang`, `make`).

## Concepts

- `gem` installs libraries into `$PREFIX` (system-wide for Termux);
  **Bundler** (`bundler` gem) locks them per project in `Gemfile.lock`.
- Native-extension gems compile C code at install time, so the compiler
  toolchain matters.
- Ruby version managers (rbenv and friends) may exist as Termux packages —
  check with `pkg search rbenv` rather than assuming a name; the system
  `ruby` package is enough to start.

## Procedure

### 1. Installation

```bash
pkg install ruby
```

### 2. Version verification

```bash
ruby --version      # prints "ruby 3.x.x ..." (varies by Termux release)
gem --version       # prints the RubyGems version
which ruby gem      # both should resolve under $PREFIX/bin
```

### 3. Initial configuration

Skip gem documentation to speed up installs (writes `~/.gemrc`):

```bash
echo '--no-document' >> ~/.gemrc
gem install bundler   # per-project dependency manager
bundle --version      # verify
```

### 4. Creating a sample project

```bash
mkdir -p ~/projects/hello-ruby
cd ~/projects/hello-ruby
nano word_stats.rb
```

```ruby
#!/usr/bin/env ruby
# frozen_string_literal: true

# Count word frequencies from a file given as ARGV[0] or from STDIN.
text = ARGV[0] ? File.read(ARGV[0]) : $stdin.read

counts = text.downcase.scan(/\w+/).tally
counts.sort_by { |_word, n| -n }.first(10).each do |word, n|
  puts format('%5d  %s', n, word)
end
```

### 5. Running the practical example

```bash
chmod +x word_stats.rb
echo "termux is a terminal. terminal on android." > sample.txt
ruby word_stats.rb sample.txt     # prints the ten most frequent words
ruby word_stats.rb                # reads from stdin: Ctrl+D to end
```

Exact output depends on the input text.

A Bundler-managed project:

```bash
bundle init                       # creates a Gemfile
bundle add json                   # adds a dependency and locks it
bundle exec ruby -e 'puts JSON.generate(ok: true)'
```

## Updating and removing the environment

```bash
pkg upgrade ruby                 # update the interpreter via pkg
gem update                       # update installed gems
gem update bundler               # update one gem
pkg uninstall ruby               # remove Ruby (gems go with it)
```

Keep `bundler` installed for projects that use it; run `bundle update`
inside a project to refresh its locked gems.

## Common errors

| Symptom | Fix |
|---|---|
| `ruby: command not found` | `pkg install ruby`, then open a new session |
| `gem: command not found` | Same as above — `gem` ships with the `ruby` package |
| `failed to build native extension` | `pkg install build-essential`, then retry `gem install` |
| `Could not find gem ... in any of the gem sources` | Run `bundle install` inside the project, or check the gem name |
| `LoadError: cannot load such file ...` | Missing gem or wrong working directory — `gem list`, then `gem install <name>` or `bundle exec` |
| Long `gem install` ends with `[Process completed (signal 9) - press Enter]` | Android killed it — keep Termux foregrounded or use `termux-wake-lock` |
| `Permission denied` writing to `$PREFIX` gems | You are not the Termux user, or storage is full — check `df -h ~` |

## Troubleshooting

1. `ruby -e 'puts RUBY_VERSION'` — confirm the interpreter runs at all.
2. `gem env` — shows gem paths, executable directory and sources.
3. `bundle check` — tells you whether the project's gems are installed.
4. If a native gem fails, read the first compiler error; usually a
   missing header from a dependency (`pkg search <library>`).

## Known limitations on Android

- No root/`sudo`; gems install under `$PREFIX` as your Termux user.
- Only one system Ruby version is available at a time; older versions are
  not kept in the repository, so pin dependencies with `Gemfile.lock`.
- Gems requiring desktop-only libraries or background daemons (for
  example database servers) need those pieces installed separately —
  see chapter 09.
- GUI frameworks (Tk, etc.) do not run without a display server.
- The interpreter is native and fast; ordinary scripts, gems and web
  frameworks work normally on Android.

## Security considerations

- Review `Gemfile` sources and gems before `bundle install`; install
  scripts run arbitrary code.
- Keep gems updated (`bundle update` / `gem update`) for security fixes.
- Do not run downloaded `.rb` files you have not read.

## References

- [Ruby (Termux Wiki)](https://wiki.termux.dev/wiki/Development_Environments)
- [termux/termux-packages](https://github.com/termux/termux-packages)
- [Ruby documentation](https://docs.ruby-lang.org/)
- [RubyGems documentation](https://guides.rubygems.org/)

---

[? Chapter overview](README.md)

