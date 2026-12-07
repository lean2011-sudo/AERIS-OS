# AERIS OS

[![Windows Qt build](https://github.com/lean2011-sudo/AERIS-OS/actions/workflows/windows-qt.yml/badge.svg?branch=main)](https://github.com/lean2011-sudo/AERIS-OS/actions/workflows/windows-qt.yml)
[![Debian Linux Qt build](https://github.com/lean2011-sudo/AERIS-OS/actions/workflows/linux-debian.yml/badge.svg?branch=main)](https://github.com/lean2011-sudo/AERIS-OS/actions/workflows/linux-debian.yml)

AERIS OS is an independent Linux distribution project focused on a polished, modern desktop that combines the visual clarity of macOS with the flexibility and productivity features associated with Windows.

> **Project status:** Early development. AERIS OS has no bootable image or dedicated desktop session. The Qt Quick shell is an application intended to run under a regular Linux desktop session; a Debian CI workflow is configured for Linux build and offscreen checks. A visible KDE/Wayland VM check remains outstanding.

## Vision

- A distinctive, elegant desktop with translucent surfaces, subtle motion and a first-class dock.
- Practical multitasking, window snapping and workspace management.
- A capable file manager and a unified system settings application.
- Native Linux application support and a curated app store.
- Optional Windows application compatibility through a clearly separated compatibility layer.
- A reliable installer and an installable ISO, tested in a virtual machine before any real-hardware installation.

## Development principles

1. Build on a trusted Linux base rather than writing a kernel or package manager from scratch.
2. Keep the desktop experience, system integration and ISO build configuration in clearly separated components.
3. Prefer open standards and free/open-source components.
4. Never claim a feature works until it has been implemented and tested.
5. Test boot and installation changes in a VM first. Do not overwrite a host system or physical disk during development.
6. Keep the project buildable and documented at every milestone.

## Initial technical direction

The initial desktop UI prototype uses Qt 6 Quick / QML. Qt Quick provides reusable UI components and built-in animation support, making it a useful foundation for prototyping the AERIS visual language. This does not yet make it a Wayland compositor or a complete desktop environment. Debian 13 Trixie is the initial Linux validation target; Debian Live `live-build` remains a candidate for a separate future image build.

For Linux dependencies, a repeatable build and the KDE first-start path, see [Linux development and first start](docs/LINUX-FIRST-BOOT.md).

See [Architecture](docs/ARCHITECTURE.md), [Linux first start](docs/LINUX-FIRST-BOOT.md), [Desktop prototype](docs/DESKTOP-PROTOTYPE.md), [Roadmap](docs/ROADMAP.md) and [Codex instructions](AGENTS.md).

## Repository layout

```text
.
├── .github/workflows/
│   ├── linux-debian.yml
│   └── windows-qt.yml
├── AGENTS.md
├── .gitignore
├── CMakeLists.txt
├── docs/
│   ├── ARCHITECTURE.md
│   ├── DESKTOP-PROTOTYPE.md
│   ├── DECISIONS.md
│   ├── LINUX-FIRST-BOOT.md
│   └── ROADMAP.md
├── packaging/aeris-shell.desktop
├── README.md
├── scripts/
│   ├── build-linux.sh
│   └── run-aeris-shell.sh
├── qml/
│   ├── Main.qml
│   └── pages/
│       ├── AboutPage.qml
│       ├── BrowserPage.qml
│       ├── FilesPage.qml
│       ├── HomePage.qml
│       ├── StorePage.qml
│       └── TerminalPage.qml
├── src/main.cpp
└── tests/
    ├── quicktest.cpp
    └── qml/tst_desktop.qml
```

## Current status

- [x] Project repository created
- [x] Project vision and initial direction documented
- [x] Select Qt 6 Quick / QML for the initial desktop UI prototype
- [x] Create the first interactive desktop-shell prototype
- [x] Build, check interactions and confirm startup on Windows CI
- [x] Add navigable shell views with explicitly local Files, Browser, Store and Terminal previews
- [x] Pass Windows Qt CI build, startup smoke check and 12 Qt Quick interaction checks ([run 47876398086](https://github.com/lean2011-sudo/AERIS-OS/actions/runs/47876398086))
- [x] Add Debian Trixie Linux build/test workflow and KDE app launch entry
- [x] Set Debian 13 Trixie with KDE Plasma/KWin as the initial Linux validation target
- [ ] Build and validate the desktop prototype on a local development machine
- [ ] Visually validate AERIS as a Wayland client in a Debian 13 KDE Plasma VM
- [ ] Select and validate the distribution base and image-building workflow
- [ ] Create a reproducible bootable ISO
- [ ] Test boot and installation in a virtual machine

## Safety

AERIS OS is developed and tested in isolated virtual machines first. Do not run destructive disk, partitioning, bootloader or installer commands on a daily-use machine. Any installer work must include explicit target-disk confirmation and safeguards.

## License

No license has been selected yet. Until one is added, all rights are reserved by default.
