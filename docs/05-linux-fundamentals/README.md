# 5. Linux fundamentals

| Command | Purpose |
|---|---|
| `pwd` | Show the current directory |
| `ls` | List files |
| `cd folder` | Enter a directory |
| `mkdir folder` | Create a directory |
| `touch file.txt` | Create an empty file |
| `cp source destination` | Copy a file |
| `mv old new` | Move or rename a file |
| `rm file` | Delete a file |
| `cat file` | Print a file |
| `less file` | Read a long file |
| `clear` | Clear the terminal |
| `exit` | Close the shell |

## Safe file workflow

```bash
mkdir -p ~/projects/demo
cd ~/projects/demo
printf 'Hello from Termux\n' > hello.txt
cat hello.txt
```

Be careful with `rm -r` and commands copied from the internet. Read a command before running it, especially when it uses `sudo`, `rm`, downloads, or executes content from a URL.

## Help

```bash
command --help
man command
```

Some packages may not include manual pages by default. The `--help` option is usually the fastest first step.

---

[← Previous guide](../04-initial-configuration/README.md) | [Back to contents](../README.md) | [Next guide →](../06-package-management/README.md)
