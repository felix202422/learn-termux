# 🛡️ 11. Cybersecurity and responsible use

> [!NOTE]
> **⏱ 60-second summary:** This chapter sets the ethical and legal
> boundaries for everything else in the guide: only test systems you own
> or have explicit written permission to test. You learn what authorized
> practice looks like, how to build an isolated lab on hardware you
> control, and how to keep keys, tokens and personal data out of public
> repositories. Read it before you run any security tool — these rules
> apply everywhere else in this guide.

## Overview

Termux is a powerful development and administration environment. Used
responsibly, it is an excellent place to learn networking and security
skills. This chapter defines the boundaries: what legitimate practice
looks like, what this repository will never document, and how to build a
safe laboratory.

## Objectives

After this chapter you will be able to:

- State the authorization rules that apply to every security test.
- Set up a safe practice environment on hardware you own.
- Recognize the difference between learning, testing, and attacking.
- Handle sensitive data so it never leaks into public repositories.

## Requirements

- Completed [Networking](../10-networking/README.md) for the tooling
  basics.

## Concepts

### Authorization and legal boundaries

The single rule that governs everything in this chapter:

> [!IMPORTANT]
> **Only run security tools against devices, accounts, networks, and
> applications that you own, or that you have explicit written
> [permission](../glossary.md#permissions) to test.**

- Scanning or accessing someone else's network without permission is
  illegal in most jurisdictions, even when no damage is done.
- "I only looked" or "I didn't change anything" is not a defense.
- Permission must be **specific and revocable** — a friend's shrug is
  not authorization. Testing contracts, bug-bounty program scopes, and
  lab network documentation are.

This repository documents tools for education and authorized testing
only. It does **not** provide instructions for unauthorized access,
credential theft, malware, evasion of detection, or disruption.

### What legitimate practice looks like

| Activity | Example of authorized scope |
|---|---|
| Learning networking | Your own phone, your own Wi-Fi, a lab VM on your laptop |
| Vulnerability assessment | Your own applications, or a system inside a written engagement scope |
| Security training | Deliberately vulnerable lab environments (e.g. DVWA, WebGoat, or similar) running **on your own machine** |
| CTF practice | Organized events where attacking the provided targets is explicitly permitted |
| Defensive work | Hardening and monitoring **your own** systems |

### Building a safe laboratory

A good Termux security lab stays entirely inside equipment you control:

1. **Your own devices.** Practice network scans against your home
   network where you are the administrator.
2. **Local virtual machines.** Run intentionally vulnerable targets in
   a VM on your computer, isolated from your production network.
3. **Cloud sandboxes.** Some providers offer free-tier servers you can
   legitimately test — they are still yours, so testing them is
   authorized.
4. **Keep it isolated.** Use a separate lab network or VM host-only
   networking so lab traffic cannot wander onto networks you do not
   control.

### Responsible vulnerability assessment

When you test something legitimately, follow a professional process:

1. **Define scope** — which systems, which tests, which time window.
2. **Get it in writing** — even for friends or small projects.
3. **Minimize impact** — prefer read-only checks first; avoid denial of
   service even in tests.
4. **Document findings** — what you saw, how you saw it, affected
   version.
5. **Report responsibly** — contact the project's security channel
   ([see SECURITY.md](../../SECURITY.md) for how this repository handles
   reports); give maintainers reasonable time to fix before disclosure.
6. **Dispose of data** — delete any personal data collected during the
   test.

### Sensitive files

Never publish:

- `~/.ssh/id_ed25519` (or any private key)
- API keys and access tokens
- Passwords and cookies
- Personal backups
- Private `.env` files

Use `.gitignore`,
[environment variables](../glossary.md#environment-variable), and a
password manager where appropriate. Review `git diff --cached` before
every commit.

## Safe practice checklist

- Learn on your own phone, local lab, or an authorized training
  platform.
- Protect passwords, tokens, SSH private keys, and personal data.
- Review scripts before executing them.
- Keep packages updated ([`pkg upgrade`](../glossary.md#package-manager-pkg-and-apt)).
- Avoid downloading random scripts and piping them directly into a
  shell (`curl … | sh`).
- Do not scan, attack, or access systems without permission.
- Report security issues responsibly to the affected project.

| ❌ Don't | ✅ Do |
|---|---|
| Scan a network you do not own "just to see" | Write down the scope and get permission before running any tool |
| Commit `~/.ssh/id_ed25519` or a `.env` file | Ignore them with `.gitignore` and review `git diff --cached` first |

## Verification

Sanity-check that your lab is isolated before running any scan:

```bash
ip addr            # confirm which network you are on
```

Confirm the target is one you own or are authorized to test. If you
cannot answer that question with certainty — **stop**.

<details>
<summary>🔍 <b>Try it yourself</b></summary>

Run the check, then answer the authorization question in writing:

```bash
ip addr
```

Note which network the phone is on and write one sentence naming why
you are allowed to test it — you own it, or a written scope covers it.
If you cannot write that sentence, stop here: no scan should run.

</details>

## Common errors

| Symptom | Meaning |
|---|---|
| Temptation to scan "just to see" a neighbor's network | Out of scope — do not proceed |
| A tool fails with permission errors | Some raw-socket operations need capabilities Termux does not grant by default; work within your lab's allowed methods |
| A tutorial online shows attacks against random IPs | Outdated/unsafe material — do not follow it |

## Troubleshooting

If a security tool will not run in Termux, first check whether the
package exists (`pkg search <tool>`), then confirm your lab target is
reachable. Tool limitations on Android (missing capabilities, no raw
sockets in some cases) are documented in
[Networking](../10-networking/README.md).

## Security considerations

- Test only what you are authorized to test — every time, no exceptions.
- Treat everything you collect during a test as sensitive data.
- Do not keep exploit tooling or stolen data on your phone after a
  engagement ends.

## References

- [Termux project](https://termux.dev/)
- [OWASP — authorization and safe testing practices](https://owasp.org/www-project-web-security-testing-guide/)
- [This repository's security policy](../../SECURITY.md)
- [CERT/CC — reporting a vulnerability](https://kb.cert.org/vuls/report/)

---

> [!WARNING]
> **❌ Common mistakes**
>
> - **Scanning "just to see what's around you"** → confirm you own the
>   target or hold written scope first — running the scan alone can be
>   an offence, regardless of the result.
> - **Piping a downloaded script straight into a shell** (`curl … | sh`)
>   → read it first, then run it — you cannot un-run a script.
> - **Committing a key or token "just for now"** → add it to
>   `.gitignore` before `git add`; once pushed, rotate the credential —
>   deleting the file later does not unshare it.

---

## ⌨️ Quick reference

| Command | What it does |
|---|---|
| `pkg search <tool>` | Check whether a security tool exists in the Termux repos |
| `ip addr` | Confirm which network the phone is on before any test |
| `git diff --cached` | Review exactly what a commit would publish |
| `ssh-keygen -t ed25519` | Create a key pair — keep the private key local |
| `cat SECURITY.md` | Read this repository's responsible-reporting policy |

[← Previous guide](../10-networking/README.md) | [Back to contents](../README.md) | [Next guide →](../12-storage-and-permissions/README.md)
