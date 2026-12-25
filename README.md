# dotfiles

Terminal setup: **WezTerm** (window) + **zellij** (panes/sessions) + **fish** (shell) + **starship** (prompt).
Each top-level folder is a [GNU stow](https://www.gnu.org/software/stow/) package that mirrors `$HOME`.

## New machine (macOS or Linux)

```sh
git clone https://github.com/riasc/dotfiles.git ~/Documents/projects/dotfiles
cd ~/Documents/projects/dotfiles && ./install.sh          # auto: desktop on macOS / Linux with a display, else core
```

`install.sh` installs Homebrew packages, symlinks the configs with stow, and clones the nvim config. Pick a subset explicitly:

| command | links | use for |
| ------- | ----- | ------- |
| `./install.sh core` | fish, starship, zellij | servers, containers, headless boxes |
| `./install.sh desktop` | core + wezterm, alacritty | laptops, workstations |
| `./install.sh fish zellij` | exactly those folders | anything else |

- `Brewfile` is the CLI toolset for every machine; `Brewfile.desktop` holds macOS casks (wezterm, font, miniforge) and is only used for desktop packages on macOS.
- Linux: Homebrew needs `curl`, `git` and a C toolchain (Debian/Ubuntu: `sudo apt install build-essential curl git`). Homebrew has no Linux casks, so for desktop packages the script downloads the JetBrainsMono Nerd Font itself and asks you to install [WezTerm](https://wezterm.org/install/linux.html) manually.
- The configs only use a tool if it is installed (starship, zoxide, fzf, eza, bat, mamba, zellij autostart). A machine without eza keeps the normal `ls`.
- Per-machine settings go in untracked `~/.config/fish/local.fish`.

## Layout

| package | links to | notes |
| ------- | -------- | ----- |
| `fish/` | `~/.config/fish/config.fish` | portable; machine-specific bits go in untracked `~/.config/fish/local.fish` |
| `wezterm/` | `~/.config/wezterm/wezterm.lua` | hides tab bar (zellij owns tabs), Option acts as Alt |
| `zellij/` | `~/.config/zellij/config.kdl` | only overrides; everything else is zellij's defaults |
| `starship/` | `~/.config/starship.toml` | |
| `alacritty/` | `~/.config/alacritty/alacritty.yml` | legacy |
| nvim | [riasc/nvim](https://github.com/riasc/nvim) | separate repo, cloned by `install.sh` |

## How stow is used

Every top-level **folder** is a stow package and gets linked into `$HOME`; the files at the repo root (`README.md`, `Brewfile`, `install.sh`, `environment_ide.yml`) are not linked.

- Link everything: `stow --no-folding -t ~ fish wezterm zellij starship alacritty`. `install.sh` runs this for the chosen subset.
- Link or unlink one package: `stow --no-folding -t ~ zellij` / `stow -D -t ~ zellij`.
- `--no-folding` links individual files, never whole directories, so apps can write their own state next to the config without it landing in the repo.
- Stow refuses to overwrite a real file. If it reports a conflict, move the existing file away and re-run.
- After linking, edit the file in `~/.config/...` as usual; it is the repo file, so `git status` here shows the change.

## Replaced commands

`fish/.config/fish/config.fish` shadows some standard commands, but only on machines where the replacement is installed. Use `command <name>` to run the original.

| command | now runs | notes |
| ------- | -------- | ----- |
| `ls` | `eza --icons --group-directories-first` | |
| `ll` | `eza -l --icons --git --group-directories-first` | overrides fish's built-in `ll` |
| `cat` | `bat --paging=never` | `command cat` for the original |
| `ma` / `ms` | `mamba activate` / `mamba search` | new shortcuts |

Not replaced, only added: `z` / `zi` (zoxide; plain `cd` is untouched), Ctrl+r / Ctrl+t / Alt+c (fzf key bindings; Ctrl+r replaces fish's default history search).
When you add an alias or key binding that shadows something, add it to this table.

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
