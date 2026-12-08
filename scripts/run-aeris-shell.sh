#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
app="${AERIS_SHELL_BIN:-${repo_root}/build/aeris-shell}"

if [[ ! -x "${app}" ]]; then
    printf 'AERIS Desktop was not found at %s. Build it with scripts/build-linux.sh first.\n' "${app}" >&2
    exit 1
fi

if [[ -z "${WAYLAND_DISPLAY:-}" && -z "${DISPLAY:-}" ]]; then
    printf 'No graphical session was found. Start this script from a KDE Plasma Wayland or X11 session.\n' >&2
    exit 1
fi

# Keep the session-provided Qt platform, display, and desktop-service settings.
exec "${app}" "$@"
