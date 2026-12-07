# OpenAI Codex CLI

A Docker image for running the OpenAI Codex CLI in an isolated container based on Node.js (Alpine).</br>
The process inside the container runs as a non-root user, while the current working directory
and the `~/.codex` config are mounted from the host as volumes.

Build
```bash
$ ./build.sh
```

Setup
```bash
$ mkdir -p ~/.codex/entrypoint.d ~/.codex/home ~/.codex/tmp
$ cp codex.sh ~/bin/codex
$ chmod +x ~/bin/codex
```

Auth
```bash
codex login --device-auth
```

Run
```bash
$ cd ~/foo/bar/project
$ codex
```
