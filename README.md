# Claude Code for Raspberry Pi 4 (8GB)

Run Claude Code via Docker on your ARM64-based Raspberry Pi.

## 🚀 Quick Start

### 1. Clone this repository

```bash
git clone https://github.com/YOUR_USERNAME/claude-code-pi.git
cd claude-code-pi
```

### 2. Build the Docker Image

```bash
docker build -t claude-code-arm64 .
```

### 3. Authenticate Claude (First Run)

```bash
docker run -it --rm \
  -v ${HOME}/.claude:/root/.claude \
  -v $(pwd):/workspace \
  claude-code-arm64
```

After login, you may need to copy the `.claude` config from container to host.

### 4. Use the Helper Script

```bash
chmod +x claude.sh
./claude.sh chat
```

Or link globally:

```bash
sudo ln -s $(pwd)/claude.sh /usr/local/bin/claude
claude chat
```

## 💡 Notes

- Make sure you're running Raspberry Pi OS 64-bit.
- Docker must be installed (`docker --version`).
- Volumes persist your login and mount your workspace.
