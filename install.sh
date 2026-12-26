#!/usr/bin/env bash
#
# Set up LazyVim on macOS. Safe to run more than once.
#
#   ./install.sh
#
# First run ever:  adds the LazyVim starter files to this repo. Commit them.
# On a new Mac:    uses the files and plugin versions already in this repo.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
NVIM_DIR="$HOME/.config/nvim"
STARTER_URL="https://github.com/LazyVim/starter"
PACKAGES=(neovim git lazygit fzf ripgrep fd tree-sitter-cli)

say() { printf '\n==> %s\n' "$*"; }
die() { printf '\nError: %s\n' "$*" >&2; exit 1; }

[ "$(uname -s)" = "Darwin" ] || die "this script is for macOS only."

# 1. Homebrew (its installer also sets up Apple's command line tools)
load_brew() {
  local candidate
  for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$candidate" ]; then
      eval "$("$candidate" shellenv)"
      return 0
    fi
  done
  return 0
}

command -v brew >/dev/null 2>&1 || load_brew
if ! command -v brew >/dev/null 2>&1; then
  say "Installing Homebrew (it may ask for your Mac password)"
  installer="$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  /bin/bash -c "$installer"
  load_brew
  command -v brew >/dev/null 2>&1 || die "Homebrew was not found after installing it."
fi

# 2. Neovim and the tools LazyVim uses
say "Installing packages: ${PACKAGES[*]}"
for package in "${PACKAGES[@]}"; do
  brew list --formula "$package" >/dev/null 2>&1 || brew install "$package"
done

# 3. LazyVim starter files (only when this repo has no config yet)
if [ ! -e "$REPO_DIR/init.lua" ]; then
  say "Adding the LazyVim starter files to $REPO_DIR"
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  git clone --quiet --depth 1 "$STARTER_URL" "$tmp/starter"
  rm -rf "$tmp/starter/.git"
  for item in "$tmp/starter"/* "$tmp/starter"/.[!.]*; do
    [ -e "$item" ] || continue
    # Never overwrite a file that is already in the repo
    [ -e "$REPO_DIR/$(basename "$item")" ] || cp -R "$item" "$REPO_DIR/"
  done
fi

# 4. Point Neovim at this repo, keeping a backup of any older setup
mkdir -p "$HOME/.config"
current=""
[ ! -d "$NVIM_DIR" ] || current="$(cd "$NVIM_DIR" && pwd -P)"

if [ "$current" != "$REPO_DIR" ]; then
  stamp="$(date +%Y%m%d-%H%M%S)"
  for old in "$NVIM_DIR" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"; do
    if [ -e "$old" ] || [ -L "$old" ]; then
      say "Backing up $old to $old.bak-$stamp"
      mv "$old" "$old.bak-$stamp"
    fi
  done
  say "Linking $NVIM_DIR to $REPO_DIR"
  ln -s "$REPO_DIR" "$NVIM_DIR"
fi

# 5. Plugins: the saved versions if there is a lock file, otherwise the latest
if [ -f "$REPO_DIR/lazy-lock.json" ]; then
  say "Installing the plugin versions saved in lazy-lock.json"
  nvim --headless "+Lazy! restore" +qa
else
  say "Installing plugins"
  nvim --headless "+Lazy! sync" +qa
fi

[ -f "$REPO_DIR/lazy-lock.json" ] || die "plugins did not install. Run 'nvim' to see why."

say "Done. Run 'nvim' to start."
if [ -n "$(git -C "$REPO_DIR" status --porcelain 2>/dev/null || true)" ]; then
  echo "This repo has new or changed files. Commit and push them to reuse them on your next Mac."
fi
