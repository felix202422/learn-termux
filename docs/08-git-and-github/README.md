# 🌐 8. Git and GitHub

> [!NOTE]
> **⏱ 60-second summary:** This chapter covers configuring Git on the
> phone, cloning a repository, the basic status/add/commit/push
> workflow, and SSH authentication with GitHub. It also shows how to
> keep credentials and secrets out of your commits.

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

Add the public key to GitHub under **Settings → SSH and GPG keys**. Never share `~/.ssh/id_ed25519`; only the `.pub` file is public — see [SSH key pair](../glossary.md#ssh-key-pair-public-and-private) in the glossary. Test the connection with:

```bash
ssh -T git@github.com
```

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Generate a key, print the public half, and test GitHub authentication:

```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com
```

Copy the `cat` output into GitHub's SSH key form, then run the test.
You should see a message confirming authentication succeeded for your
account (Git may exit with a non-zero status here — that is normal for
`ssh -T`).

</details>

## Safety

Never commit passwords, API keys, private SSH keys, `.env` files, or authentication cookies. Add sensitive filenames to `.gitignore` before staging files.

| ❌ Don't | ✅ Do |
|---|---|
| Commit `.env` files and API keys, then try to remove them later | Add sensitive filenames to `.gitignore` before `git add .` |
| Share `~/.ssh/id_ed25519` to "make setup easier" | Share only the `.pub` file — the private key stays on the phone |

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Committing a secret after it landed in history** → add it to `.gitignore` *before* `git add .` — removing it later does not erase old commits.
> - **Sharing the private key instead of the `.pub` file** → publish only `id_ed25519.pub` — the private key must stay on the phone.
> - **Using your personal email when you want privacy** → use GitHub's no-reply address in `git config` — your address otherwise appears in every commit.
> - **Pushing before configuring `user.name` and `user.email`** → set both first — Git refuses commits without an identity.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `git config --global user.name "Your Name"` | set the name attached to your commits |
| `git clone <url>` | copy a remote repository to the phone |
| `git status` | show changed files before staging |
| `git add . && git commit -m "Describe the change"` | stage and record changes |
| `git push` | upload commits to GitHub |
| `ssh -T git@github.com` | test SSH authentication with GitHub |

[← Previous guide](../07-programming-environments/README.md) | [Back to contents](../README.md) | [Next guide →](../09-databases/README.md)
