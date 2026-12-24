#!/bin/sh
# Runs inside the test image as the non-root user: copy the repo, install, verify.
# usage: run.sh "<profiles>"
set -eu
profiles=${1:-base}
rm -rf "$HOME/dotfiles"
mkdir -p "$HOME/dotfiles"
cp -R /dotfiles/. "$HOME/dotfiles/"
cd "$HOME/dotfiles"
echo "==> install.sh (profiles: $profiles)"
DOTFILES_SRC="$HOME/dotfiles" DOTFILES_PROFILES="$profiles" sh install.sh
echo "==> verify.sh"
export PATH="$HOME/.local/bin:$HOME/.local/share/mise/shims:$PATH"
PROFILES="$profiles" bash .github/verify.sh
