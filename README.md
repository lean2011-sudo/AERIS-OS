# AERIS OS

AERIS OS is an independent Linux distribution project focused on a polished, modern desktop that combines the visual clarity of macOS with the flexibility and productivity features associated with Windows.

> **Project status:** Early development. AERIS OS is not yet bootable. The repository contains an early Qt Quick desktop-shell prototype; it has not yet been validated through a successful local build and launch.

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

The initial desktop UI prototype uses Qt 6 Quick / QML. Qt Quick provides reusable UI components and built-in animation support, making it a useful foundation for prototyping the AERIS visual language. This does not yet make it a Wayland compositor or a complete desktop environment. Debian and Debian Live `live-build` remain the initial candidates for the distribution base and image build.

See [Architecture](docs/ARCHITECTURE.md), [Desktop prototype](docs/DESKTOP-PROTOTYPE.md), [Roadmap](docs/ROADMAP.md) and [Codex instructions](AGENTS.md).

## Repository layout

```text
.
├── AGENTS.md
├── CMakeLists.txt
├── qml/
│   └── Main.qml
├── src/
│   └── main.cpp
├── docs/
│   ├── ARCHITECTURE.md
│   ├── DECISIONS.md
│   ├── DESKTOP-PROTOTYPE.md
│   └── ROADMAP.md
└── README.md
```

## Current status

- [x] Project repository created
- [x] Project vision and initial direction documented
- [x] Select Qt 6 Quick / QML for the initial desktop UI prototype
- [x] Create the first interactive desktop-shell prototype
- [ ] Build and validate the desktop prototype on a development machine
- [ ] Select and validate the distribution base and image-building workflow
- [ ] Create a reproducible bootable ISO
- [ ] Test boot and installation in a virtual machine

## Safety

AERIS OS is developed and tested in isolated virtual machines first. Do not run destructive disk, partitioning, bootloader or installer commands on a daily-use machine. Any installer work must include explicit target-disk confirmation and safeguards.

## License

No license has been selected yet. Until one is added, all rights are reserved by default.
