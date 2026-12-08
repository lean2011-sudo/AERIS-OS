# KDE Plasma / Wayland visual validation

## Purpose

Use this checklist to validate AERIS Desktop as a normal Qt application inside a real Debian 13 KDE Plasma session. This is a visual/manual test that complements the automated offscreen CI checks.

AERIS does **not** replace Plasma, KWin, the login manager, or system services in this milestone. Do not select an experimental AERIS login session or change the VM boot configuration.

## Safe test environment

1. Create a disposable Debian 13 virtual machine with KDE Plasma.
2. Select a Plasma Wayland session at the login screen.
3. Keep the VM disk separate from the host's disks and take a VM snapshot before testing.
4. Do not run partitioning, formatting, bootloader, or installer commands. This test does not need elevated privileges.

## Build and inspect

From the repository root in the VM:

```sh
sudo apt update
sudo apt install --no-install-recommends \
  build-essential cmake ninja-build \
  qt6-base-dev qt6-declarative-dev qt6-declarative-dev-tools \
  qml6-module-qtquick-controls qml6-module-qtquick-layouts \
  qml6-module-qttest qt6-wayland desktop-file-utils

bash scripts/build-linux.sh
bash scripts/inspect-kde-session.sh
```

The diagnostic script is read-only. It reports whether the session advertises Wayland or X11 and whether the AERIS executable is present. It does not prove successful rendering.

## Launch

First try the session's default Qt platform selection:

```sh
bash scripts/run-aeris-shell.sh
```

If the VM is confirmed to be running Plasma Wayland, a second explicit Wayland test can be made with:

```sh
QT_QPA_PLATFORM=wayland bash scripts/run-aeris-shell.sh
```

If the explicit Wayland launch fails, save the terminal error and retry without the override. Do not silently classify an X11 fallback as a successful Wayland test.

## Visual acceptance checklist

Record each item as Pass, Fail, or Not tested.

- [ ] The application opens and remains responsive.
- [ ] The window title is shown correctly.
- [ ] The window can be moved, resized, minimized, maximized, and closed using KWin.
- [ ] The interface remains usable at 1280×800.
- [ ] The interface remains usable at 1024×768.
- [ ] The interface remains usable at 800×600, or a specific limitation is recorded.
- [ ] Plasma display scaling at 100% and 125% is checked.
- [ ] The dock and overlays remain inside the window.
- [ ] Launcher search, page navigation, Settings, and Escape work with mouse and keyboard.
- [ ] No Qt/QML errors appear in the terminal during normal navigation.
- [ ] Closing AERIS leaves the Plasma session running normally.

The Meta+Space shortcut may conflict with a Plasma global shortcut. Record the observed behavior; do not change global shortcuts as part of this test.

## Report template

Copy this into the test report:

```text
Date:
Debian release:
VM software and version:
Virtual CPU / RAM:
Display resolution:
Plasma version:
Session type:
QT_QPA_PLATFORM:
AERIS commit:
Build result:
Visual checklist:
Terminal warnings/errors:
Known limitations:
```

Do not include usernames, home-directory paths, private network details, or other personal information in a public report.

## What this test does not prove

A successful visual run only validates AERIS as a Qt application inside the tested Plasma session. It does not prove that AERIS is a complete desktop environment, a replacement session, an installer, or a bootable Linux distribution. ISO creation and installation testing remain separate future milestones.
```
