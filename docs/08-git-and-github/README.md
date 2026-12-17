# 8. Git and GitHub

## Configure Git

```bash
pkg install git
git config --global user.name "Your Name"
git config --global user.email "your-email@example.com"
```

Use the email associated with your GitHub account or GitHub's no-reply email if you prefer not to expose your personal address.

## Clone a repository

```bash
git clone https://github.com/username/repository.git
cd repository
```

## Basic workflow

```bash
git status
git add .
git commit -m "Describe the change"
git push
```

## SSH authentication

Create a key on the phone:

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
cat ~/.ssh/id_ed25519.pub
```

Add the public key to GitHub under **Settings → SSH and GPG keys**. Never share `~/.ssh/id_ed25519`; only the `.pub` file is public. Test the connection with:

```bash
ssh -T git@github.com
```

## Safety

Never commit passwords, API keys, private SSH keys, `.env` files, or authentication cookies. Add sensitive filenames to `.gitignore` before staging files.

---

[← Previous guide](../07-programming-environments/README.md) | [Back to contents](../README.md) | [Next guide →](../09-databases/README.md)
