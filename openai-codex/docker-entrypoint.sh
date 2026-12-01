#!/bin/bash
set -euo pipefail
# ----------------------------------------------------------------------------------------------------------------------
if [[ "${1:-}" =~ ^(/bin/)?(ba)?sh$ ]]; then
  # override cmd (example: docker run image /bin/bash)
  exec su-exec "${USER_NAME}" "$@"
else
  # run default cmd
  chown "${USER_NAME}:${USER_NAME}" "${CODEX_HOME}"
  chmod 700 "${CODEX_HOME}"
  exec su-exec "${USER_NAME}" /usr/local/bin/codex "$@"
fi
