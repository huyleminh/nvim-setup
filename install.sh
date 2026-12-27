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
MIN_NVIM="0.11.2" # required by LazyVim
ORIGINAL_PATH="$PATH"
PACKAGES=(neovim git lazygit fzf ripgrep fd tree-sitter-cli node imagemagick)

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

# Homebrew may already have an older Neovim, so check the version too
nvim_ok() {
  "$1" --clean --headless -c "if has('nvim-$MIN_NVIM') | qall! | else | cquit | endif" >/dev/null 2>&1
}

NVIM="$(brew --prefix)/bin/nvim"
if ! nvim_ok "$NVIM"; then
  say "Upgrading Neovim (LazyVim needs $MIN_NVIM or newer)"
  brew update
  brew upgrade neovim
  nvim_ok "$NVIM" || die "$NVIM is still missing or older than $MIN_NVIM. Try: brew unpin neovim; brew reinstall neovim"
fi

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
  "$NVIM" --headless "+Lazy! restore" +qa
else
  say "Installing plugins"
  "$NVIM" --headless "+Lazy! sync" +qa
fi

[ -f "$REPO_DIR/lazy-lock.json" ] || die "plugins did not install. Run 'nvim' to see why."

say "Done. Run 'nvim' to start."

# Check which Neovim the terminal itself will run
shell_nvim="$(PATH="$ORIGINAL_PATH" command -v nvim || true)"
if [ -z "$shell_nvim" ]; then
  echo "First add Homebrew to your terminal, then open a new window:"
  echo "  echo 'eval \"\$($(brew --prefix)/bin/brew shellenv)\"' >> ~/.zprofile"
elif ! nvim_ok "$shell_nvim"; then
  echo "Warning: your terminal runs an older Neovim at $shell_nvim."
  echo "Remove it, or put $(brew --prefix)/bin before it in your PATH. The new one is $NVIM."
fi
if [ -n "$(git -C "$REPO_DIR" status --porcelain 2>/dev/null || true)" ]; then
  echo "This repo has new or changed files. Commit and push them to reuse them on your next Mac."
fi
