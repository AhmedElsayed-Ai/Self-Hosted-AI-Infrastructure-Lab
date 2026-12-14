#!/usr/bin/env bash
# Newly assembled read-only diagnostic reference, not an original lab script.
# No installation, configuration changes, model downloads or inference requests.
# Run on an authorized Linux lab host; review output before sharing.
set -u
section() { printf '\n--- %s ---\n' "$1"; }
section 'Ollama service'
if command -v systemctl >/dev/null 2>&1; then
  systemctl is-active ollama || true
  systemctl status ollama --no-pager --lines=10 || true
fi
section 'Local model inventory'
if command -v ollama >/dev/null 2>&1; then
  ollama --version
  ollama list || true
  ollama ps || true
fi
section 'Local API (default loopback endpoint)'
if command -v curl >/dev/null 2>&1; then
  curl --fail --silent --show-error --max-time 5 http://127.0.0.1:11434/api/tags || true
  printf '\n'
fi
section 'Hardware visibility'
if command -v lspci >/dev/null 2>&1; then
  lspci | grep -Ei 'vga|3d|display' || true
fi
if command -v nvidia-smi >/dev/null 2>&1; then
  nvidia-smi || true
fi
section 'Memory and disk'
free -h || true
df -h / || true
section 'Listening sockets'
if command -v ss >/dev/null 2>&1; then ss -lnt || true; fi
# Inspect UI logs separately after identifying the actual installation method.
