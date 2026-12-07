# Instructions for coding agents

These instructions apply to the entire AERIS OS repository.

## Project context

AERIS OS is intended to become a real, installable Linux distribution with its own desktop experience. It is not merely a theme or a web mock-up.

## Working rules

- Read the README and relevant files in `docs/` before making architectural changes.
- Keep changes small, coherent and testable. Explain what changed and how it was verified.
- Do not invent completed functionality, test results, release versions or compatibility claims.
- Prefer maintainable, documented, open-source components.
- Keep the system image/build configuration separate from desktop-shell code.
- Do not add proprietary services, paid APIs or mandatory online accounts.
- Do not commit secrets, credentials, personal data or machine-specific paths.
- Do not run destructive commands against the host machine or physical disks.
- Treat disk partitioning, formatting, bootloader installation and installer automation as high-risk: implement safeguards and test only in disposable VMs.
- Do not replace project decisions silently. Record significant choices and their rationale in `docs/DECISIONS.md`.

## Current technical direction

Debian is the initial base-system candidate. Debian Live `live-build` is the candidate image-building tool. These are a starting direction, not a claim that the final stack has already been validated.

Before selecting the desktop framework, compare realistic options with respect to native Linux integration, accessibility, performance on modest hardware, maintainability, packaging and animation support. Present trade-offs before locking in a major decision.

## Code quality

- Include setup and build instructions for new contributors.
- Add tests or reproducible validation steps where practical.
- Run relevant checks after changes and report failures honestly.
- Keep documentation aligned with the actual code.
