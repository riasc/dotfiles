#!/usr/bin/env bash
# Bootstrap a machine: install packages, then symlink configs with stow.
# Safe to re-run.
set -euo pipefail
cd "$(dirname "$0")"

PACKAGES=(fish wezterm zellij starship alacritty)

# 1. Homebrew (macOS and Linux)
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  [ -x "$b" ] && eval "$("$b" shellenv)" && break
done

# 2. Packages
brew bundle --file=Brewfile

# 3. Symlink configs. --no-folding links individual files, so apps can write
#    their own state files into ~/.config/<app> without touching the repo.
#    If stow reports a conflict, move the existing file away and re-run.
stow --no-folding -t "$HOME" --restow "${PACKAGES[@]}"

# 4. Neovim config is its own repo
if [ ! -d "$HOME/.config/nvim" ]; then
  git clone https://github.com/riasc/nvim.git "$HOME/.config/nvim"
fi

# 5. Default shell
FISH="$(command -v fish)"
grep -qxF "$FISH" /etc/shells || echo "$FISH" | sudo tee -a /etc/shells >/dev/null
[ "$SHELL" = "$FISH" ] || echo "Run: chsh -s $FISH"
echo "Done."
