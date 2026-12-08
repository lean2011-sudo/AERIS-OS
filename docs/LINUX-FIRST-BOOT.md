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
  qml6-module-qttest qt6-wayland desktop-file-utils
```

From the repository root, build and run the automated Qt Quick checks:

```sh
bash scripts/build-linux.sh
```

Then start the application from the logged-in Plasma session:

```sh
bash scripts/run-aeris-shell.sh
```

KWin manages the AERIS window like any other application. Installing under a prefix visible in the session's `XDG_DATA_DIRS` adds **AERIS Desktop** to the application menu. To stage the files inside the repository without registering them in KDE, run:

```sh
cmake --install build --prefix "$PWD/build/stage"
```

The staged launcher entry is `build/stage/share/applications/aeris-shell.desktop`; it is not registered in KDE by this staging command. Run the staged executable directly with `build/stage/bin/aeris-shell`.

The existing desktop CI workflow includes a Debian Trixie job that checks shell syntax, compiles, installs, runs the Qt Quick suite offscreen, runs the `aeris-shell-startup` CTest, and repeats the startup check on the staged executable. The CTest check verifies the app remains alive for five seconds using Qt's offscreen platform; it does not verify visible rendering in Plasma. A visual Wayland check requires the VM steps above.

## CI validation record

GitHub Actions run [47903050405](https://github.com/lean2011-sudo/AERIS-OS/actions/runs/47903050405) completed successfully on 7 December 2026 for commit `9a15a0e780f175dd609671f2fd97c7c39fa0f2eb`. It built on Debian Trixie, passed `aeris-shell-quicktests`, installed to a staging prefix, and kept the staged executable running for the five-second offscreen startup check. Its Windows job passed configure/build, the desktop startup smoke check, and 12 Qt Quick interaction tests.

The latest run [47906108121](https://github.com/lean2011-sudo/AERIS-OS/actions/runs/47906108121) passed on commit `3dd0340cbfff38b4b2060c49a2d2b15b3b7de00f`. Debian Trixie passed both CTests (`aeris-shell-quicktests` and `aeris-shell-startup`; 2/2, 0 failures), validated and staged the desktop entry, and the staged executable remained alive for five seconds. The Qt 6.8 QTP0004 CMake warning about QML subdirectories is resolved. Windows Qt 6.8.3/MSVC 2022 passed configure/build, startup smoke check, and all 12 Qt Quick interaction tests. These are CI/offscreen results, not a visible KDE/Wayland VM check. No local Linux build or Plasma VM run has been performed.

Debian CI still prints non-fatal Qt configuration warnings that XKB development files are unavailable and that Debian's dynamically loaded QML plugins have no CMake link targets in scope. This build relies on Debian's installed Qt/QML runtime modules; the CI startup checks confirm they load in that environment. A self-contained deployment outside a system with those runtime modules is not validated.

## KDE/Wayland boundary

The app leaves the Qt platform plugin and session variables alone, so in a Plasma session Qt can use the session's Wayland or X11 connection. The `qt6-wayland` package provides the Qt Wayland platform plugin; Debian's `libqt6gui6` package provides the offscreen plugin used by CI. AERIS is not a Wayland compositor and does not replace KWin.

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
- [Debian Qt GUI runtime plugin file list](https://packages.debian.org/trixie/amd64/libqt6gui6/filelist)
- [Debian Live Manual](https://live-team.pages.debian.net/live-manual/html/live-manual/)
- [KDE KWin developer documentation](https://develop.kde.org/docs/plasma/kwin/)
