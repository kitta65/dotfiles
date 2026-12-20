#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.local/bin:$PATH"
./init.zsh
sudo ln -sf "$HOME/.local/bin/mise" /usr/local/bin/mise
if [ -d "$HOME/.local/share/mise/shims" ]; then
  for tool in node nvim tmux; do
    if [ -e "$HOME/.local/share/mise/shims/$tool" ]; then
      sudo ln -sf "$HOME/.local/share/mise/shims/$tool" "/usr/local/bin/$tool"
    fi
  done
fi
