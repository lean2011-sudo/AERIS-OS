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
