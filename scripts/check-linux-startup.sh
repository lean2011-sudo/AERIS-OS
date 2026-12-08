#!/usr/bin/env bash
set -euo pipefail

app="${1:?Usage: check-linux-startup.sh /path/to/aeris-shell}"
startup_seconds="${AERIS_STARTUP_CHECK_SECONDS:-5}"

if [[ ! -x "${app}" ]]; then
    printf 'AERIS Desktop executable is missing or not executable: %s\n' "${app}" >&2
    exit 1
fi

if ! [[ "${startup_seconds}" =~ ^[1-9][0-9]*$ ]]; then
    printf 'AERIS_STARTUP_CHECK_SECONDS must be a positive integer.\n' >&2
    exit 1
fi

if ! command -v timeout >/dev/null 2>&1; then
    printf 'The startup check requires the GNU coreutils timeout command.\n' >&2
    exit 1
fi

log_file="$(mktemp)"
trap 'rm -f -- "${log_file}"' EXIT
set +e
timeout --signal=TERM --kill-after=2s "${startup_seconds}s" "${app}" >"${log_file}" 2>&1
startup_status=$?
set -e

if [[ "${startup_status}" -ne 124 ]]; then
    cat "${log_file}" >&2
    printf 'AERIS Desktop exited before the %s-second startup check completed (status %s).\n' \
        "${startup_seconds}" "${startup_status}" >&2
    exit 1
fi

printf 'AERIS Desktop remained running for %s seconds.\n' "${startup_seconds}"
