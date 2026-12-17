# Contributing

Thank you for helping improve Learn Termux.

## Good contributions

- Fix inaccurate or outdated commands.
- Improve explanations for beginners.
- Add tested tutorials with clear prerequisites.
- Improve accessibility, spelling, and navigation.
- Report broken official links.

## Before opening a pull request

1. Test commands on a clean or well-documented Termux installation.
2. Explain Android version or device-specific limitations.
3. Do not include passwords, tokens, private keys, or personal data.
4. Keep examples safe and within authorized environments.
5. Use clear commit messages.

## Suggested commit messages

- `docs: clarify F-Droid installation steps`
- `docs: add Python starter project`
- `fix: correct package command`

## Tutorial structure

Every tutorial chapter should follow this structure so that guides stay
consistent and predictable:

1. **Overview** — what the chapter covers and why it matters.
2. **Objectives** — what the reader will be able to do afterwards.
3. **Requirements** — what must be installed or configured first.
4. **Concepts** — short explanation of the relevant background.
5. **Procedure** — installation or configuration steps.
6. **Commands** — each command shown with an explanation.
7. **Verification** — expected output or how to confirm success.
8. **Practical example** — a small, runnable exercise.
9. **Common errors** — frequent failures and what they mean.
10. **Troubleshooting** — how to recover.
11. **Security considerations** — risks and safe practice.
12. **References** — official sources used.

Not every chapter needs all twelve headings, but new tutorials should use
this structure as the default.

## Writing rules

- Verify commands against official Termux documentation or the
  `termux/termux-packages` repository before submitting them.
- Never present fabricated command output, version numbers, or test
  results. If something was not tested on a physical Android device,
  state that explicitly.
- Use fenced code blocks with a language tag (`bash`, `text`, `markdown`).
- Link to official sources instead of third-party mirrors when possible.
- Keep the tone practical and accessible to beginners without removing
  technical depth.
