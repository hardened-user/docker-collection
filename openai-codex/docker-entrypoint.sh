#!/bin/bash
set -euo pipefail
# ----------------------------------------------------------------------------------------------------------------------
if [[ "${1:-}" =~ ^(/bin/)?(ba)?sh$ ]]; then
  # Start the requested shell
  exec su-exec "${USER_NAME}" "$@"
else
  # Run scripts from /entrypoint.d
  shopt -s dotglob nullglob
  for script in /entrypoint.d/*; do
    [[ -f "$script" ]] || continue
    if [[ -x "$script" ]]; then
      "$script"
    elif [[ "$script" == *.sh ]]; then
      bash "$script"
    fi
  done
  # Start Codex
  chown "${USER_NAME}:${USER_NAME}" "${CODEX_HOME}"
  chmod 700 "${CODEX_HOME}"
  exec su-exec "${USER_NAME}" /usr/local/bin/codex "$@"
fi
