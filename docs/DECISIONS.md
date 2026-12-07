# AERIS OS — Architecture decisions

This file records decisions and their status. Proposed items are not final until validated.

## 0001 — Build a real distribution, not only a theme

- **Status:** Accepted
- **Decision:** AERIS OS is intended to become an installable Linux distribution with a custom desktop experience.
- **Reason:** The project goal includes system integration, applications, installation and a bootable image.

## 0002 — Start from an established Linux distribution

- **Status:** Accepted as initial direction
- **Decision:** Investigate Debian as the base and Debian Live `live-build` as the image-building tool.
- **Reason:** This avoids taking on kernel, package-manager and installer development before the desktop itself exists.
- **Revisit when:** The first image prototype exposes limitations or a better-supported base is identified.

## 0003 — Keep the desktop stack undecided until prototyped

- **Status:** Accepted
- **Decision:** Do not lock in a compositor, window manager or UI framework before comparing prototypes.
- **Reason:** These choices affect performance, hardware support, accessibility and long-term maintenance.

## 0004 — First Linux target uses Debian Trixie and KDE Plasma/KWin

- **Status:** Accepted for the first Linux client milestone; not a final distribution/session commitment
- **Decision:** Build and test the existing Qt 6/QML application on Debian 13 Trixie, and first run it as an ordinary application in a KDE Plasma session. Let KWin provide Wayland compositing and window management. Keep Debian Live `live-build` as a later image-building candidate.
- **Reason:** This reuses the requested Linux foundation and existing KDE desktop services while avoiding a new compositor or risky session replacement during the first boot milestone. Trixie provides a Qt 6 package set above the project's current Qt 6.5 minimum.
- **Consequences:** Add a Debian Linux build/test path, a KDE application launcher entry and VM instructions. Audio, network, Bluetooth, power, notifications, file operations and system settings remain with Plasma/system services until a specific integration is implemented and tested. A dedicated AERIS session and live ISO are not part of this phase.
- **Revisit when:** The app has been visually tested as a Wayland client in a Debian 13 KDE VM and session start/stop, recovery and service ownership can be evaluated.
