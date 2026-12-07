# AERIS Desktop 0.1 — prototype notes

## What exists in this milestone

The Qt Quick shell prototype includes:
- A dark, layered desktop background and translucent panel surfaces.
- A top system bar with page label, connectivity indicator and clock.
- A centered welcome panel and desktop information cards.
- A dock with animated hover feedback and prototype section selection.
- An application launcher overlay with six prototype entries.
- A searchable application launcher with keyboard focus and an empty-results message.
- A Settings preview with selectable appearance samples and working category navigation.
- A quick-settings panel with interactive Wi-Fi, Bluetooth and night-light demo toggles.
- A live clock that refreshes once per second.
- An application search that filters the prototype catalog and shows an empty state when there are no matches.
- Animated launcher, Settings and quick-settings overlays. The resizable window starts windowed and has a smaller minimum size.
- Keyboard shortcuts: Meta+Space or Ctrl+Space opens the launcher; Escape closes the active overlay.

## Important limitations

This is a UI prototype, not yet a complete desktop environment:
- Launcher and dock entries update the selected section; native applications and full section-specific pages are not implemented yet.
- Appearance selections and quick-setting toggles are in-app preview state only; they do not change system appearance, networking or Bluetooth.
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

### Windows development setup

The Windows CI configuration uses Qt 6.8.3 for MSVC 2022 x64. Install Python 3.13, CMake 3.21 or newer, and Visual Studio 2022 Build Tools with the C++ desktop workload. Then install the matching Qt kit and build from PowerShell:

```powershell
python -m pip install aqtinstall==3.3.0
python -m aqt install-qt --outputdir C:\Qt windows desktop 6.8.3 win64_msvc2022_64
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DCMAKE_PREFIX_PATH="C:/Qt/6.8.3/msvc2022_64"
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
$env:PATH = "C:\Qt\6.8.3\msvc2022_64\bin;" + $env:PATH
.\build\Release\aeris-shell.exe
```

The Qt Quick interaction checks use the offscreen platform. The desktop executable itself opens as a normal Windows window.

The CMake project installs the executable under the platform's standard binary directory. Generated build files belong in the ignored `build/` directory.

## Interaction and build notes

- The launcher filters its six sample entries as text is entered. Opening it clears the previous query and focuses the search field.
- Settings categories update the preview heading and explanatory text. Appearance samples show the selected choice, but no system preference is changed.
- Closing Settings returns to the section that was open before Settings. Opening another overlay closes the current one.
- A one-second timer keeps the clock and date card current while the application is open.
- Qt Quick tests cover launcher search and Escape, Settings category/theme selection and return navigation, the Wi-Fi switch, dock selection, and clock formatting/timer updates.
- The Windows workflow compiles the app, runs those checks offscreen, and performs a five-second startup smoke check. Its latest result appears in the Windows Qt build badge in the README; this prototype is still not an operating system.

## Validation record

- 2026-12-07: [Windows Qt build run 47869866463](https://github.com/lean2011-sudo/AERIS-OS/actions/runs/47869866463) passed with Qt 6.8.3 and MSVC 2022 on `windows-2022`.
- CMake configuration and compilation succeeded. The Qt Quick suite passed all six checks covering launcher search/Escape, Settings navigation and theme selection, Wi-Fi toggle, dock selection, and clock formatting/updates.
- The workflow kept the desktop process running for its five-second startup check.
- This is hosted CI evidence, not a local GUI session or visual inspection. On the local Windows machine used for this work, Windows Application Control blocked execution of the temporary Python runtime needed to install Qt; no system security settings were changed.

## Next engineering milestone

Validate the Qt build and run the shell on a supported development machine. Then replace demo actions with real desktop services and prototype the compositor/window-management layer separately. Do not treat this application window as the final desktop shell.
