#!/usr/bin/env bash
set -euo pipefail

# Read-only diagnostics for a logged-in Linux desktop session.
# This script does not change session settings or system configuration.

print_setting() {
    local label="$1"
    local value="$2"
    if [[ -n "$value" ]]; then
        printf '%-22s %s\n' "$label" "$value"
    else
        printf '%-22s %s\n' "$label" "(not set)"
    fi
}

printf 'AERIS desktop session diagnostics\n'
printf '%s\n' '---------------------------------'
print_setting "Desktop" "${XDG_CURRENT_DESKTOP:-}"
print_setting "Session type" "${XDG_SESSION_TYPE:-}"
print_setting "Wayland display" "${WAYLAND_DISPLAY:-}"
print_setting "X11 display" "${DISPLAY:-}"
print_setting "Qt platform override" "${QT_QPA_PLATFORM:-}"
print_setting "Qt Quick backend" "${QT_QUICK_BACKEND:-}"

if [[ -n "${XDG_SESSION_ID:-}" ]] && command -v loginctl >/dev/null 2>&1; then
    printf '\nSystemd login session (if available):\n'
    loginctl show-session "$XDG_SESSION_ID" -p Type -p Desktop -p Remote --no-pager 2>/dev/null || true
fi

app="${AERIS_SHELL_BIN:-$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/build/aeris-shell}"
printf '\nAERIS executable\n'
if [[ -x "$app" ]]; then
    printf 'Found and executable: %s\n' "$app"
else
    printf 'Not found or not executable: %s\n' "$app"
    printf 'Build first with: bash scripts/build-linux.sh\n'
fi

printf '\nSession assessment\n'
if [[ "${XDG_SESSION_TYPE:-}" == "wayland" && -n "${WAYLAND_DISPLAY:-}" ]]; then
    printf '%s\n' 'A Wayland session is advertised by the desktop environment.'
elif [[ -n "${WAYLAND_DISPLAY:-}" ]]; then
    printf '%s\n' 'A Wayland display socket is present; confirm the session type with your desktop settings.'
elif [[ -n "${DISPLAY:-}" ]]; then
    printf '%s\n' 'An X11 display is available. This is not a Wayland validation run.'
else
    printf '%s\n' 'No graphical display was detected. Run this from a logged-in desktop session.'
fi

printf '\nThis report is diagnostic only; it does not prove that AERIS rendered correctly.\n'
