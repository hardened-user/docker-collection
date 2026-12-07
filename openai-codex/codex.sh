#!/bin/bash
# ----------------------------------------------------------------------------------------------------------------------
docker run -it --rm --network host --name codex-$RANDOM \
  -v "$(pwd):/workspace:rw" \
  -v "${HOME}/.codex/entrypoint.d:/entrypoint.d:ro" \
  -v "${HOME}/.codex/home:/home/codex/.codex:rw" \
  -v "${HOME}/.codex/tmp:/tmp:rw" \
  -e "TZ=UTC" \
  hardeneduser/openai-codex:latest --no-daemon --sandbox danger-full-access "$@"
