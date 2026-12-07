# AERIS OS — Initial architecture

**Status:** Proposed direction; subject to prototypes and testing.

## 1. System foundation

Initial target: Debian 13 “Trixie” for Linux development and the first desktop-client trials. Debian 13.8 was released on 21 November 2026. This is a target for validation, not a claim that a distribution image exists.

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

The UI framework and compositor/window-manager approach are not decided yet. The current Qt 6 Quick / QML app remains the shell UI prototype. For the first Linux milestone, run it as a normal Wayland client inside KDE Plasma, letting KWin manage the window. Qt Quick is not a compositor and this does not create an AERIS login session.

Keep the first integration boundary small: use Plasma/KDE services for hardware and session functions, and add AERIS service connections in separately reviewable pieces. Consider a selectable AERIS session only after its startup, shutdown, fallback session, accessibility and service ownership are understood. Retain KWin rather than starting a custom compositor project.

The current Qt Quick prototype now presents these areas as pages inside one shell window. Files, Browser, Store and Terminal are preview views backed only by bundled sample data and local UI logic. They are not yet integrated with the host filesystem, network, package manager or command shell, and do not settle the longer-term architecture above.

## 2.1 Linux system-service boundary

| Capability | Initial owner | AERIS status |
| --- | --- | --- |
| Window management and workspaces | KWin | KWin manages the ordinary AERIS app window; no workspace API is connected. |
| Audio | Plasma audio integration with PipeWire/WirePlumber | Not connected. |
| Network | NetworkManager and Plasma network applet | Not connected; current toggle is local preview state. |
| Bluetooth | BlueZ and Plasma Bluetooth integration | Not connected; current toggle is local preview state. |
| Power | PowerDevil/UPower | Not connected. |
| Notifications | KDE notification service / freedesktop notification interface | Not connected. |
| File operations | KDE KIO or a deliberately scoped Qt API | Current Files page uses bundled examples only. |
| System settings | KDE System Settings and KCMs | Current settings page changes preview state only. |

Prefer documented desktop interfaces and existing KDE services. Avoid direct hardware control in QML. Any real integration must handle missing services and rejected requests, and must not imply success before the system confirms it.

## 2.2 Linux build and image separation

The CMake app builds against Debian's Qt 6 packages. `scripts/build-linux.sh` runs CMake, compiles, and executes the Qt Quick tests. The Debian Linux workflow is configured to perform the same work in a disposable Trixie container and run a headless startup smoke check. This validates Linux compilation/runtime initialization, not visible Wayland rendering.

Debian Live `live-build` remains the candidate for a future image build. Keep its configuration outside this CMake project. No live-build configuration, installer, bootable image or AERIS-specific login session is included yet.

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
