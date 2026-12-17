# 11. Cybersecurity and responsible use

Termux is a powerful development and administration environment. Use it only on devices, accounts, networks, and applications that you own or are explicitly authorized to test.

## Safe practice

- Learn on your own phone, local lab, or an authorized training platform.
- Protect passwords, tokens, SSH private keys, and personal data.
- Review scripts before executing them.
- Keep packages updated.
- Avoid downloading random scripts and piping them directly into a shell.
- Do not scan, attack, or access systems without permission.
- Report security issues responsibly to the affected project.

## Sensitive files

Never publish:

- `~/.ssh/id_ed25519`
- API keys and access tokens
- Passwords and cookies
- Personal backups
- Private `.env` files

Use `.gitignore`, environment variables, and a password manager where appropriate.

## Scope

This guide focuses on legitimate learning, programming, automation, and system administration. It does not provide instructions for unauthorized access, credential theft, malware, evasion, or disruption.

---

[← Previous guide](../10-networking/README.md) | [Back to contents](../README.md) | [Next guide →](../12-storage-and-permissions/README.md)
