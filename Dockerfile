FROM arm64v8/node:18-bullseye

RUN apt-get update && apt-get install -y \
    git \
    ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code --force --no-os-check

WORKDIR /workspace

ENTRYPOINT ["claude"]
