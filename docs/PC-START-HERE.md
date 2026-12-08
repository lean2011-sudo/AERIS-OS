# AERIS OS — PC Start Here

Last prepared: 8 December 2026

This document is the hand-off point for continuing AERIS OS from a Windows PC.

## Current GitHub state

- Repository: https://github.com/lean2011-sudo/AERIS-OS
- Main branch: `main`
- PR #2: Debian Linux build and KDE first-start path — open.
- PR #3: KDE Plasma / Wayland visual validation preparation — open.
- Development branch for the next work: `codex/kde-wayland-validation`.
- PR #3 is stacked on PR #2. Keep that relationship in mind when reviewing or merging.
- The latest automated run for PR #3 (run 48030089503) passed both jobs: Debian Trixie and Windows Qt.
- No visible KDE/Wayland VM test has been completed.
- No ISO or installer exists yet.

PR links:
- https://github.com/lean2011-sudo/AERIS-OS/pull/2
- https://github.com/lean2011-sudo/AERIS-OS/pull/3
- https://github.com/lean2011-sudo/AERIS-OS/actions/runs/48030089503

## 1. Get the project on Windows

Open PowerShell. Choose the folder where you keep projects, then run:

```powershell
cd D:\Projekte
git clone --branch codex/kde-wayland-validation https://github.com/lean2011-sudo/AERIS-OS.git "AERIS OS"
cd "AERIS OS"
git status
```

If the repository already exists locally:

```powershell
cd "D:\Projekte\AERIS OS"
git fetch origin
git switch codex/kde-wayland-validation
git pull
git status
```

Open the folder in VS Code:

```powershell
code .
```

Do not copy files from another branch over this working tree. Do not force-push or reset branches as a shortcut.

## 2. First checks

Before making changes:

1. Open PR #2 and PR #3 in the browser.
2. Confirm their current base/head branches and check status.
3. Check the latest GitHub Actions run linked above; do not assume the status in this document is still current.
4. Run `git status` and make sure there are no uncommitted changes.
5. Read `AGENTS.md`, `README.md`, `docs/ARCHITECTURE.md`, `docs/ROADMAP.md`, and `docs/KDE-WAYLAND-TEST.md`.

The current automated CI run passed, but the CI desktop launch uses the offscreen platform. It is not a visible Plasma rendering test.

## 3. What to do next

### Immediate next step — integrate the stacked pull requests safely

- Review PR #2 first. Merge it only after confirming its current diff and checks.
- Then refresh PR #3 against the updated PR #2 / main history. If GitHub reports a branch conflict or outdated base, resolve it deliberately; do not force-push.
- Review PR #3 and its CI again after the base is updated.
- Keep the two PRs separate until their dependency is clear.

### Then — visible KDE Plasma / Wayland test

Use a disposable Debian 13 VM with KDE Plasma and a Plasma Wayland login session. Follow `docs/KDE-WAYLAND-TEST.md`.

Record the real result for:
- Launch and close behavior.
- KWin move/resize/minimize/maximize.
- 1280×800, 1024×768 and 800×600 layouts.
- 100% and 125% display scaling.
- Dock, launcher, overlays and keyboard behavior.
- Qt/QML warnings and errors.

Do not claim Wayland success if the app actually ran through X11 or the offscreen platform.

## 4. Product / architecture boundary

AERIS currently is a Qt 6 / C++ / QML desktop-shell application intended to run inside Debian with KDE Plasma / KWin.

In this phase:
- Plasma and KWin provide the real desktop session and window management.
- AERIS is an application window, not yet a replacement desktop session.
- Preview Files, Browser, Store and Terminal pages are not full system integrations.
- Network, Bluetooth, audio, power and other service-looking controls must not be described as controlling the real system unless implemented and tested.
- There is no bootable AERIS ISO or installer yet.

Do not start a custom compositor, kernel, package manager, or installer before the current desktop integration is verified.

## 5. Codex task for the next development session

After the visible VM test, ask Codex to inspect the actual current repository state and implement the next small, testable milestone:

```text
Continue AERIS OS from the current GitHub branch and inspect the repository before editing.
Read AGENTS.md, README.md, docs/ARCHITECTURE.md, docs/ROADMAP.md,
docs/KDE-WAYLAND-TEST.md and the current pull request state.

First report the exact current branch, commit, working-tree status, open PRs,
and latest CI results. Do not assume this hand-off document is still current.

The immediate goal is to improve AERIS as a well-behaved Qt desktop shell
inside Debian KDE Plasma / KWin, not to replace the compositor.

Only implement a small feature if its behavior can be tested. Preserve
Windows and Debian CI. Keep preview-only features clearly labelled.
Do not claim real system integration without implementing and testing it.
Do not create an ISO, installer, partition disks, or change boot settings.
Do not merge PRs or push to main without explicit approval.

Finish with a concise report of changed files, tests run, test results,
known limitations, and the next smallest milestone.
```

## Definition of the next milestone being complete

- PR history is clean and understandable.
- Windows and Debian CI pass on the final PR commits.
- AERIS visibly launches in a real Debian KDE Plasma Wayland VM.
- The manual checklist has recorded results, including failures.
- Known limitations are documented honestly.

Only after these points should the project move toward deeper desktop integration and, later, a reproducible live ISO.
