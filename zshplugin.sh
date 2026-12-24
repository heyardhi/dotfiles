#!/usr/bin/env bash
#
# Bootstrap Oh My Zsh and the external plugins used in zshrc.
# Safe to re-run: anything already installed is skipped.

set -euo pipefail

# Detect home dir based on user
if [ "$EUID" -eq 0 ]; then
  USER_HOME="/root"
else
  USER_HOME="$HOME"
fi

# -- Requirements ------------------------------------------
for cmd in zsh git curl; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "❌ '$cmd' is required but not installed. Install it first." >&2
    exit 1
  fi
done

# -- Oh My Zsh ---------------------------------------------
ZSH="${ZSH:-$USER_HOME/.oh-my-zsh}"

if [ -d "$ZSH" ]; then
  echo "✅ Oh My Zsh already installed, skip..."
else
  echo "⬇️ Installing Oh My Zsh..."
  # KEEP_ZSHRC=yes -> don't overwrite the ~/.zshrc symlinked from this repo
  # RUNZSH=no      -> don't drop into a new zsh session, so this script can continue
  # (the installer still offers to change your default shell to zsh)
  KEEP_ZSHRC=yes RUNZSH=no \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi
printf "\n"

# -- Plugins -----------------------------------------------
ZSH_CUSTOM="${ZSH_CUSTOM:-$ZSH/custom}"
PLUGIN_DIR="$ZSH_CUSTOM/plugins"

# List plugin (name|repo)
plugins=(
  "zsh-syntax-highlighting|https://github.com/zsh-users/zsh-syntax-highlighting.git"
  "zsh-autosuggestions|https://github.com/zsh-users/zsh-autosuggestions.git"
  "ohmyzsh-full-autoupdate|https://github.com/Pilaton/OhMyZsh-full-autoupdate.git"
)

echo "🚀 Installing ZSH plugins..."

for plugin in "${plugins[@]}"; do
  name="${plugin%%|*}"
  repo="${plugin#*|}"

  if [ -d "$PLUGIN_DIR/$name" ]; then
    echo "✅ $name already installed, skip..."
  else
    echo "⬇️ Installing $name..."
    git clone --depth 1 "$repo" "$PLUGIN_DIR/$name"
  fi
  printf "\n"
done

echo "✨ Done! Restart your terminal or run: exec zsh"
