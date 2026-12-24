# Install everything with: brew bundle --file=Brewfile
# Keep this current: add a tool here the moment you install it (with a comment).

# --- shell & terminal ---
brew "fish"         # shell
brew "starship"     # prompt
brew "zellij"       # terminal multiplexer
brew "fisher"       # fish plugin manager
brew "stow"         # symlink dotfiles into $HOME

# --- navigation & search ---
brew "zoxide"       # smart cd
brew "fzf"          # fuzzy finder (Ctrl+r, Ctrl+t, Alt+c)
brew "fd"           # find alternative
brew "ripgrep"      # grep alternative

# --- viewing ---
brew "eza"          # ls replacement
brew "bat"          # cat with syntax highlighting
brew "tree"
brew "glow"         # markdown reader

# --- system ---
brew "htop"
brew "btop"         # resource monitor
brew "gdu"          # disk usage analyzer
brew "wget"

# --- dev ---
brew "git"
brew "lazygit"      # git TUI
brew "lazydocker"   # docker TUI
brew "neovim"       # config lives in github.com/riasc/nvim
brew "fnm"          # fast node manager
brew "node"

if OS.mac?
  cask "wezterm"
  cask "font-jetbrains-mono-nerd-font"
  cask "miniforge"      # native conda + mamba
  cask "claude-code"
end
