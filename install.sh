#!/usr/bin/env bash
# Bootstrap a machine: install packages, then symlink configs with stow.
#
# Usage: ./install.sh [core | desktop | <package>...]
#   core      fish starship zellij            (servers, headless, containers)
#   desktop   core + wezterm alacritty        (laptops/workstations)
#   <package> any folder(s) in this repo, e.g. ./install.sh fish zellij
#   (none)    desktop on macOS or a Linux box with a display, else core
#
# Safe to re-run. Linux needs curl, git and a C toolchain for Homebrew
# (Debian/Ubuntu: sudo apt install build-essential curl git).
set -euo pipefail
cd "$(dirname "$0")"

CORE=(fish starship zellij)
DESKTOP=("${CORE[@]}" wezterm alacritty)
OS="$(uname -s)"

# --- choose packages ---
if [ $# -eq 0 ]; then
  if [ "$OS" = Darwin ] || [ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then set -- desktop; else set -- core; fi
fi
case "$1" in
  core)    PACKAGES=("${CORE[@]}") ;;
  desktop) PACKAGES=("${DESKTOP[@]}") ;;
  *)       PACKAGES=("$@") ;;
esac
for p in "${PACKAGES[@]}"; do
  [ -d "$p" ] || { echo "unknown package: $p (folders: $(ls -d */ | tr -d / | tr '\n' ' '))" >&2; exit 1; }
done
GUI=0
for p in "${PACKAGES[@]}"; do case "$p" in wezterm|alacritty) GUI=1 ;; esac; done
echo "Linking: ${PACKAGES[*]}"

# --- 1. Homebrew (macOS and Linux) ---
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
  [ -x "$b" ] && eval "$("$b" shellenv)" && break
done

# --- 2. Packages ---
brew bundle --file=Brewfile                                   # CLI tools, all machines
if [ "$OS" = Darwin ] && [ "$GUI" = 1 ]; then
  brew bundle --file=Brewfile.desktop                         # casks: wezterm, fonts, ...
fi
if [ "$OS" = Linux ] && [ "$GUI" = 1 ]; then
  # Homebrew has no Linux casks: font is fetched directly, wezterm is manual.
  if ! fc-list 2>/dev/null | grep -qi "JetBrainsMono Nerd"; then
    tmp="$(mktemp)"
    curl -fsSL https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip -o "$tmp"
    mkdir -p "$HOME/.local/share/fonts/JetBrainsMonoNerd"
    unzip -qo "$tmp" -d "$HOME/.local/share/fonts/JetBrainsMonoNerd" && fc-cache -f
    rm -f "$tmp"
  fi
  command -v wezterm >/dev/null || echo "NOTE: install WezTerm yourself: https://wezterm.org/install/linux.html"
fi

# gh extensions (gh-dash is not a Homebrew formula)
if command -v gh >/dev/null && ! gh extension list 2>/dev/null | grep -q gh-dash; then
  gh extension install dlvhdr/gh-dash || echo "NOTE: could not install gh-dash; run: gh extension install dlvhdr/gh-dash"
fi

# --- 3. Symlink configs ---
# --no-folding links individual files, so apps can write their own state
# into ~/.config/<app> without touching the repo. On a stow conflict, move
# the existing file away and re-run.
stow --no-folding -t "$HOME" --restow "${PACKAGES[@]}"

# --- 4. Neovim config is its own repo ---
if [ ! -d "$HOME/.config/nvim" ]; then
  git clone https://github.com/riasc/nvim.git "$HOME/.config/nvim"
fi

# --- 5. Default shell ---
FISH="$(command -v fish)"
grep -qxF "$FISH" /etc/shells || echo "$FISH" | sudo tee -a /etc/shells >/dev/null
[ "$SHELL" = "$FISH" ] || echo "Run: chsh -s $FISH"
echo "Done."
