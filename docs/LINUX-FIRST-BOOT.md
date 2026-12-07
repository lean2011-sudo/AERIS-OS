# Linux development and first start

## Scope

This phase makes the existing Qt Quick app buildable on Debian and easy to launch from a graphical session. The first run is an ordinary application window managed by KDE Plasma/KWin. It does not replace `plasmashell`, provide a login session, or make an ISO. The preview pages still do not operate real system services.

Debian 13.8 “Trixie” was released on 21 November 2026. Its archive provides Qt 6.8.2, which satisfies this project's Qt 6.5 CMake minimum. The target is Debian Trixie amd64 in the initial CI job; other architectures and a real KDE VM still need testing.

## Debian 13 KDE Plasma VM

Create a disposable Debian 13 VM using the normal Debian installer. During installation select the KDE Plasma desktop and a Wayland session. Keep the VM's virtual disk separate from the host. This repository does not configure partitions, bootloaders or VM disks.

In the VM, install the build tools and QML runtime modules:

```sh
sudo apt update
sudo apt install --no-install-recommends \
  build-essential cmake ninja-build \
  qt6-base-dev qt6-declarative-dev qt6-declarative-dev-tools \
  qml6-module-qtquick-controls qml6-module-qtquick-layouts \
  qml6-module-qttest qt6-wayland qt6-qpa-plugins desktop-file-utils
```

From the repository root, build and run the automated Qt Quick checks:

```sh
bash scripts/build-linux.sh
```

Then start the application from the logged-in Plasma session:

```sh
bash scripts/run-aeris-shell.sh
```

KWin manages the AERIS window like any other application. The launcher can also find **AERIS Desktop** after installation of the CMake `install` target. To stage an install in the repository without changing the VM, run:

```sh
cmake --install build --prefix "$PWD/build/stage"
```

The installed launcher entry is `build/stage/share/applications/aeris-shell.desktop`. Run the staged executable directly with `build/stage/bin/aeris-shell`.

The Linux CI workflow is configured to use a Debian Trixie container to compile, install, run the Qt Quick suite offscreen, and check that the GUI event loop stays alive for five seconds with Qt's offscreen platform. That smoke check verifies process startup, not visible rendering in Plasma. A visual Wayland check requires the VM steps above.

## KDE/Wayland boundary

The app leaves the Qt platform plugin and session variables alone, so in a Plasma session Qt can use the session's Wayland or X11 connection. The `qt6-wayland` package provides the Qt Wayland platform plugin. AERIS is not a Wayland compositor and does not replace KWin.

The first integration step should keep Plasma's session manager, KWin, portals and background services. A future AERIS session could keep KWin as compositor/window manager while replacing Plasma's shell, but it needs a separate session launcher, startup/shutdown handling, service ownership, accessibility and recovery testing. Do not add a selectable session until those checks pass. An alternative is continuing to run AERIS as an app inside Plasma while adding integrations gradually.

## System integration plan

| Area | Current state | Candidate integration path |
| --- | --- | --- |
| Audio | UI preview only | Reuse Plasma's audio applet and PipeWire/WirePlumber services; later use supported desktop APIs. |
| Network | Quick-settings toggle is local preview state | NetworkManager with Plasma's network applet; no network changes from AERIS today. |
| Bluetooth | Toggle is local preview state | BlueZ through KDE's Bluetooth integration; no radio changes from AERIS today. |
| Power | No battery or power service | Keep Plasma PowerDevil/UPower responsible for policies and hardware controls. |
| Notifications | No notification service | Use the freedesktop notifications interface or KDE notification APIs. |
| Files | Bundled sample tree only | Use KDE KIO for desktop-aware operations, or a separately scoped Qt file model; add permissions and error handling first. |
| System settings | In-app sample categories and themes | Keep hardware/system settings in KDE System Settings initially; AERIS appearance remains a UI-only choice. |
| Windows | AERIS is a normal resizable application window | KWin owns decorations, focus, placement, effects and input. |
| Workspaces | No workspace controls | Reuse KWin workspace behavior; evaluate a supported KWin integration before building custom controls. |

The shell must describe a capability as available only after it calls the real service and handles permission, unavailable-service and failure cases. A visual switch by itself is not system integration.

## Later live image work

Debian Live `live-build` remains a candidate for a later reproducible image. Keep image configuration outside the Qt app (for example under `live/`) and install AERIS as a Debian package or staged artifact. Before producing an ISO, pin the suite, package lists and build environment, then boot the result in a disposable VM and record the hardware/VM profile. This phase intentionally does not generate or claim an ISO.

## References

- [Debian 13 release information](https://www.debian.org/releases/trixie/)
- [Debian Qt Quick Controls package](https://packages.debian.org/trixie/qml6-module-qtquick-controls)
- [Debian Qt Wayland platform plugin](https://packages.debian.org/trixie/qt6-wayland)
- [Debian Live Manual](https://live-team.pages.debian.net/live-manual/html/live-manual/)
- [KDE KWin developer documentation](https://develop.kde.org/docs/plasma/kwin/)
