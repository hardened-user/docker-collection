ARG NODE_VERSION=26
FROM node:${NODE_VERSION}-alpine

ARG USER_NAME=codex
ARG USER_UID=1000
ARG USER_GID=1000
ARG WORKDIR=/workspace

ENV TERM="xterm"
ENV TZ="UTC"
ENV USER_NAME="${USER_NAME}"
ENV CODEX_HOME="/home/${USER_NAME}/.codex"

### APK packages
RUN apk update && \
    apk add bash tzdata ca-certificates openssh-client su-exec sudo \
        procps ripgrep \
        curl less jq yq \
        helm git github-cli \
        postgresql-client \
        android-tools-adb \
        python3 py3-pip py3-requests py3-yaml py3-ruamel.yaml py3-pillow && \
    rm -rf /var/cache/apk/*

### NPM packages
RUN npm install -g @openai/codex

### Add user
RUN getent passwd "${USER_UID}" && deluser --remove-home "$(getent passwd "${USER_UID}" | cut -d: -f1)" || true; \
    addgroup -g "${USER_GID}" "${USER_NAME}" && \
    adduser -u "${USER_UID}" -G "${USER_NAME}" -s /bin/bash -D "${USER_NAME}" && \
    mkdir -p "${WORKDIR}" && chown "${USER_NAME}:${USER_NAME}" "${WORKDIR}" && \
    mkdir -p "${CODEX_HOME}" && chown "${USER_NAME}:${USER_NAME}" "${CODEX_HOME}"

### Allow the user to manage packages via apk without a password
RUN echo "${USER_NAME} ALL=(root) NOPASSWD: /sbin/apk" > "/etc/sudoers.d/${USER_NAME}" && \
    chmod 440 "/etc/sudoers.d/${USER_NAME}"

COPY ./docker-entrypoint.sh /
ENTRYPOINT ["/docker-entrypoint.sh"]
WORKDIR "${WORKDIR}"
