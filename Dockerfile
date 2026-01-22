FROM node:20-bookworm-slim

ARG STRUCTURIZR_VERSION=v2025.11.09
ARG LIKEC4_VERSION=1.46.0
ARG LOG4BRAINS_VERSION=1.1.0

ENV DEBIAN_FRONTEND=noninteractive \
    STRUCTURIZR_HOME=/opt/structurizr-cli

# 1) System deps: graphviz + java17 + tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    unzip \
    graphviz \
    openjdk-17-jre-headless \
    && rm -rf /var/lib/apt/lists/*

# 2) Structurizr CLI (zip) + add to PATH via symlink
RUN mkdir -p "${STRUCTURIZR_HOME}" \
    && curl -fsSL "https://github.com/structurizr/cli/releases/download/${STRUCTURIZR_VERSION}/structurizr-cli.zip" -o /tmp/structurizr-cli.zip \
    && unzip -q /tmp/structurizr-cli.zip -d "${STRUCTURIZR_HOME}" \
    && rm -f /tmp/structurizr-cli.zip \
    && chmod +x "${STRUCTURIZR_HOME}/structurizr.sh" \
    && ln -sf "${STRUCTURIZR_HOME}/structurizr.sh" /usr/local/bin/structurizr-cli

# 3) Global npm tools
RUN npm i -g \
    "likec4@${LIKEC4_VERSION}" \
    "log4brains@${LOG4BRAINS_VERSION}" \
    && npm cache clean --force

# Smoke test (optional but useful for CI)
RUN structurizr-cli version >/dev/null 2>&1 || true \
    && likec4 --version \
    && log4brains --version || true

WORKDIR /work
CMD ["bash"]
