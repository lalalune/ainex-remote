#!/bin/bash
docker run -it --rm \
  -v ${HOME}/.claude:/root/.claude \
  -v $(pwd):/workspace \
  claude-code-arm64 "$@"
