# AERIS OS — Initial architecture

**Status:** Proposed direction; subject to prototypes and testing.

## 1. System foundation

Initial candidate: Debian stable.

Why:
- Mature package ecosystem and broad hardware support.
- Established installer and system administration tooling.
- Suitable foundation for a derivative distribution.

Image creation candidate: Debian Live `live-build`. It can assemble a customized live system and produce bootable images from a version-controlled configuration.

Official documentation:
- https://live-team.pages.debian.net/live-manual/

## 2. Desktop experience

The desktop should eventually contain independently maintainable components:

- **AERIS Shell:** panel, dock, overview, launcher and desktop surfaces.
- **Window management:** workspaces, tiling/snap layouts and window rules.
- **AERIS Settings:** appearance, display, sound, network, devices and system preferences.
- **AERIS Files:** file browsing and common file operations.
- **AERIS Store:** discover and install applications using the underlying package system.
- **System integration:** notifications, power, session management, portals and accessibility.

The UI framework and compositor/window-manager approach are not decided yet. A small prototype should be used to compare options before committing.

The current Qt Quick prototype now presents these areas as pages inside one shell window. Files, Browser, Store and Terminal are preview views backed only by bundled sample data and local UI logic. They are not yet integrated with the host filesystem, network, package manager or command shell, and do not settle the longer-term architecture above.

## 3. Application compatibility

- Native Linux applications are the primary supported application model.
- Flatpak may be evaluated for sandboxed desktop application distribution.
- Wine may be offered as an optional compatibility layer for selected Windows applications.
- Windows application compatibility must never be promised universally; it varies by application.

## 4. Build and test pipeline

1. Version-control all build configuration.
2. Build images in a disposable Linux build environment.
3. Run automated configuration and package checks.
4. Boot the image in QEMU or another disposable VM.
5. Test desktop startup, basic hardware abstraction, networking, shutdown and installer flow.
6. Publish checksums and release notes for test images.

No physical-disk installation is part of the early development loop.

## 5. Development environment

The project is edited on Windows using VS Code and Codex. Linux-specific build tools can run in a WSL2 Linux environment or a dedicated Linux VM. QEMU is the preferred initial target for boot testing.

The Windows host remains the development workstation; installing Linux directly on the host is not a prerequisite.
