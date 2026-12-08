# AERIS OS roadmap

This roadmap describes milestones, not promises or completed features.

## Phase 0 — Project foundation

- [x] Create the GitHub repository
- [x] Document the vision and coding-agent rules
- [ ] Confirm the first base-system release
- [ ] Compare desktop framework and compositor options
- [ ] Define a minimal prototype scope

## Phase 1 — Desktop prototype

- [ ] Create a bootable development environment
- [x] Prototype the AERIS visual language
- [x] Implement a basic shell/panel and application launcher
- [x] Add a dock prototype
- [x] Add navigable Home, Files, Browser, Store, Terminal and About preview pages
- [x] Add local sample navigation, search and explicit preview labels
- [ ] Validate keyboard, mouse and display scaling
- [ ] Test on modest hardware and in a VM

## Phase 2 — Core desktop

- [ ] Window management and workspaces
- [ ] File manager
- [ ] System settings
- [ ] Notifications, audio, network and power integration
- [ ] Accessibility and localization

## Phase 3 — Linux foundation and first boot

- [x] Target Debian 13 Trixie for the initial Linux build path
- [x] Add a Debian Qt build/test workflow while retaining Windows CI
- [x] Add scripts for repeatable Linux build/test and graphical-session launch
- [x] Add a KDE application launcher entry for the installed app
- [x] Add read-only desktop-session diagnostics
- [x] Document a safe Debian KDE Plasma / Wayland VM visual test procedure
- [x] Document the Windows PC continuation workflow
- [x] Merge the Debian Linux foundation and KDE first-start path into `main` (PR #2)
- [ ] Review and integrate the KDE validation preparation (PR #3) after fresh CI on its updated `main` base
- [ ] Build and visually validate in a Debian 13 KDE Plasma Wayland VM
- [ ] Implement and test one real desktop-service integration at a time
- [ ] Evaluate a dedicated AERIS login session while retaining KWin

## Phase 4 — Distribution image

- [ ] Reproducible Debian Live `live-build` configuration
- [ ] Package selection and update strategy
- [ ] Bootable image generation and checksums
- [ ] Boot, shutdown and installer testing in a disposable VM

## Phase 5 — Applications and compatibility

- [x] Application catalog preview
- [ ] Native package integration
- [ ] Evaluate Flatpak
- [ ] Optional Wine integration with clear compatibility notes

## Phase 6 — Alpha and release engineering

- [ ] Automated build checks
- [ ] VM test matrix
- [ ] Hardware compatibility notes
- [ ] Security/update policy
- [ ] Release notes, checksums and recovery guidance

A milestone is complete only when its acceptance criteria are documented and the result has been tested.
