FROM mcr.microsoft.com/devcontainers/javascript-node:26-bookworm

# The game server (leangame) in the version of the game, e.g. `v4.35.0` for
# `leanprover/lean4:v4.35.0`. It is installed in the home folder, not in `/workspaces`: GitHub
# Codespaces mounts its own volume over `/workspaces`, which would hide it. `start-server.sh`
# links the game next to it, where the server looks for local games. Docker caches this step:
# after a tag has moved, rebuild without cache.
COPY lean-toolchain /tmp/lean-toolchain

USER node

# the browser for the tests of the game server is not needed
RUN version="$(sed -E 's/.*:(v[0-9.]+).*/\1/' /tmp/lean-toolchain)" \
  && git clone --depth 1 --branch "$version" https://github.com/leanprover-community/lean4game.git /home/node/leangame \
  && cd /home/node/leangame && CYPRESS_INSTALL_BINARY=0 npm ci && npm cache clean --force

# install elan and the Lean toolchain of the game
RUN curl https://elan.lean-lang.org/elan-init.sh -sSf \
  | sh -s -- -y --default-toolchain "$(cat /tmp/lean-toolchain)"
ENV PATH="/home/node/.elan/bin:${PATH}"
