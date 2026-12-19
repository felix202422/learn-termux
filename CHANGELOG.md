# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
for releases of the guide.

## [Unreleased]

### Added

- Visual pass across all 17 chapters: GitHub alert callouts
  (`> [!TIP/WARNING/NOTE/IMPORTANT]`), a 60-second summary box at the
  top of each chapter, a "Common mistakes" warning block per chapter,
  and a per-chapter quick-reference cheat-sheet table.
- Emoji chapter markers and ⏱ estimated reading times in the README
  and documentation index tables.
- `docs/glossary.md` with plain-language definitions and anchors for
  every Termux/Linux term, linked inline from first use in each chapter.
- Hand-drawn SVG artwork in `assets/images/`: hero banner, three
  concept illustrations (what Termux is, storage, backup), and three
  level cards (beginner/developer/advanced).
- Four rendered learning-track posters (PNG/JPEG) for the suggested
  experience-level paths in `docs/README.md`.
- Five new Mermaid diagrams: package flow, network diagnosis, storage
  layout, backup flow, and a troubleshooting decision tree.
- Collapsible `<details>` sections for long examples in dense chapters.
- ❌/✅ comparison tables where common wrong approaches are contrasted
  with recommended ones.
- Documentation index (`docs/README.md`) with per-level study routes.
- New chapters: introduction, requirements and compatibility, package
  management, databases, networking, shell scripting, customization,
  and advanced workflows.
- Ten per-language programming guides (Bash/Zsh, Python, Java, C/C++,
  JavaScript/Node.js, PHP/Composer, Ruby, Go, Rust, Maven).
- `scripts/` with optional environment-check and backup helpers.
- Tutorial structure template and writing rules in `CONTRIBUTING.md`.
- `CHANGELOG.md` to document project changes.
- Practical project 4: version-controlling a project with Git.

### Changed

- Condensed the explanatory prose of the densest chapters (databases,
  networking, storage and permissions, shell scripting, customization)
  — redundant explanations were merged or removed while every command,
  table, warning, and link was preserved.
- Restructured `docs/` from eight flat files into 17 numbered chapter
  directories (existing content preserved via `git mv`).
- Rewritten installation chapter: distribution-channel comparison,
  Android version and architecture requirements, APK variants, update
  and migration procedures.
- Expanded chapters: initial configuration, Linux fundamentals,
  cybersecurity and responsible use, maintenance and troubleshooting,
  practical projects.
- README overhaul: audience table, prerequisites, learning routes, full
  chapter navigation; removed the stars badge.

### Fixed

- Link-check CI: per-host request throttling so rate-limited hosts
  (gnu.org) no longer fail the workflow with 429 responses; the check
  now passes locally with the same lychee version the action pins
  (v0.24.2). Also updated `actions/checkout` to v5.
- Broken closing code fence in the essential-commands chapter.
- Backup commands now use relative paths so restores land in the right
  place; rsync backup excludes its own destination directory.
- Corrected wiki links for terminal settings and building packages.

## [0.2.0] - 2026-12-15

### Added

- Screenshot contribution guidance in `assets/images/screenshots/README.md`.
- Editable Mermaid source for the learning path (`assets/learning-path.mmd`).
- Visual learning materials: banner and learning-path diagram.
- Markdown link-checking GitHub Actions workflow.

### Changed

- Refreshed the Termux learning guides in `docs/`.

## [0.1.0] - 2026-12-15

### Added

- Initial repository: README, installation, setup, essential commands,
  programming tools, Git and GitHub, practical projects, troubleshooting,
  and security/responsible-use guides.
- Contribution, security, and code-of-conduct policies. MIT license.

[Unreleased]: https://github.com/felix202422/learn-termux/compare/v0.2.0...HEAD
[0.2.0]: https://github.com/felix202422/learn-termux/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/felix202422/learn-termux/tree/v0.1.0
