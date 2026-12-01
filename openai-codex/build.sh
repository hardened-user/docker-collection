#!/bin/bash
set -eu
# ----------------------------------------------------------------------------------------------------------------------
NODE_VERSION="26"
docker build --pull --force-rm --network=host --progress=plain \
    --build-arg NODE_VERSION="${NODE_VERSION}" \
    --build-arg USER_UID="$(id -u)" \
    --build-arg USER_GID="$(id -g)" \
    -t "hardeneduser/openai-codex:latest" . "$@"
