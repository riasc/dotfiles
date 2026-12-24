# dotfiles

Terminal setup: **WezTerm** (window) + **zellij** (panes/sessions) + **fish** (shell) + **starship** (prompt).
Each top-level folder is a [GNU stow](https://www.gnu.org/software/stow/) package that mirrors `$HOME`.

## New machine

```sh
git clone https://github.com/riasc/dotfiles.git ~/Documents/projects/dotfiles
cd ~/Documents/projects/dotfiles && ./install.sh
```

`install.sh` installs Homebrew packages from the `Brewfile`, symlinks the configs with stow, and clones the nvim config.

## Layout

| package | links to | notes |
| ------- | -------- | ----- |
| `fish/` | `~/.config/fish/config.fish` | portable; machine-specific bits go in untracked `~/.config/fish/local.fish` |
| `wezterm/` | `~/.config/wezterm/wezterm.lua` | hides tab bar (zellij owns tabs), Option acts as Alt |
| `zellij/` | `~/.config/zellij/config.kdl` | only overrides; everything else is zellij's defaults |
| `starship/` | `~/.config/starship.toml` | |
| `alacritty/` | `~/.config/alacritty/alacritty.yml` | legacy |
| nvim | [riasc/nvim](https://github.com/riasc/nvim) | separate repo, cloned by `install.sh` |

## Adding a tool or config

- Installed a new CLI tool? Add it to `Brewfile` with a one-line comment, so it's never forgotten.
- New config: `mkdir -p <tool>/.config/<tool>`, put the file there, add `<tool>` to `PACKAGES` in `install.sh`, run `stow --no-folding -t ~ <tool>`.

## Tools

| tool | description |
| ---- | ----------- |
| [starship](https://starship.rs) | prompt |
| [zellij](https://zellij.dev) | terminal multiplexer |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | smart cd (`z`, `zi`) |
| [fzf](https://github.com/junegunn/fzf) | fuzzy finder (Ctrl+r / Ctrl+t / Alt+c) |
| [eza](https://github.com/eza-community/eza) | ls replacement |
| [bat](https://github.com/sharkdp/bat) | cat clone |
| [fd](https://github.com/sharkdp/fd) | find alternative |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | grep alternative |
| [btop](https://github.com/aristocratos/btop) | resource monitor |
| [gdu](https://github.com/dundee/gdu) | disk usage analyzer |
| [glow](https://github.com/charmbracelet/glow) | markdown reader |
| [lazygit](https://github.com/jesseduffield/lazygit) | git TUI |
| [lazydocker](https://github.com/jesseduffield/lazydocker) | docker TUI |
| [fnm](https://github.com/Schniz/fnm) | fast node manager |
| [fisher](https://github.com/jorgebucaran/fisher) | fish plugin manager |
| [dooit](https://github.com/kraanzu/dooit) | todo manager (pip) |
| [fkill](https://github.com/sindresorhus/fkill) | kill processes (npm) |
