# AERIS Desktop 0.1 — prototype notes

## What exists in this milestone

The first Qt Quick shell prototype includes:
- A dark, layered desktop background and translucent panel surfaces.
- A top system bar with page label, connectivity indicator and clock.
- A centered welcome panel and desktop information cards.
- A dock with hover feedback and page switching.
- An application launcher overlay with six prototype entries.
- A Settings preview with appearance choices.
- A quick-settings panel with interactive Wi-Fi, Bluetooth and night-light demo toggles.
- A live clock that refreshes once per second.
- An application search that filters the prototype catalog and shows an empty state when there are no matches.
- Keyboard shortcuts: Meta+Space opens the launcher; Escape closes overlays.

## Important limitations

This is a UI prototype, not yet a complete desktop environment:
- Dock entries switch prototype views; they do not launch native applications yet.
- Quick-setting toggles are visual state only and do not change real networking or Bluetooth.
- The window is a normal Qt application, not yet a Wayland compositor or window manager.
- The app catalog and appearance choices are sample data. Search only filters this local sample catalog.
- No ISO or installer is included in this milestone.

## Build on a Debian/Ubuntu development environment

Install the Qt 6 development packages and CMake/Ninja using your distribution's package manager. On Debian-based systems, package names may vary by release; verify availability before installing.

Then build:

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
./build/aeris-shell
```

On Windows, the same source can be opened in VS Code, but a Qt 6 desktop kit is required to compile and run it. The eventual Linux shell integration and ISO build must be validated in a Linux environment or VM.

## Next engineering milestone

Validate the Qt build and run the shell on a supported development machine. Then replace demo actions with real desktop services and prototype the compositor/window-management layer separately. Do not treat this application window as the final desktop shell.
