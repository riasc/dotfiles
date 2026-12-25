# ~/.config/fish/config.fish  (managed in dotfiles repo: fish/)
# Everything this file changes is documented in README.md ("What the fish config changes").
# Portable across macOS (Apple Silicon/Intel) and Linux. Machine-specific
# settings go in ~/.config/fish/local.fish (not tracked).

# --- PATH (fish_add_path is idempotent) ---
for p in /opt/homebrew/bin /opt/homebrew/sbin /usr/local/bin /home/linuxbrew/.linuxbrew/bin $HOME/.local/bin $HOME/Documents/tools
    test -d $p; and fish_add_path $p
end

# --- conda / mamba (first install found) ---
for d in /opt/homebrew/Caskroom/miniforge/base $HOME/miniforge3 $HOME/miniconda3
    if test -x $d/bin/conda
        test -f $d/etc/fish/conf.d/conda.fish; and source $d/etc/fish/conf.d/conda.fish
        eval $d/bin/conda "shell.fish" hook | source
        test -f $d/etc/fish/conf.d/mamba.fish; and source $d/etc/fish/conf.d/mamba.fish
        break
    end
end

if status is-interactive
    type -q starship; and starship init fish | source
    type -q zoxide; and zoxide init fish | source
    type -q fzf; and fzf --fish | source

    # Replaces ls, ll, cat -- keep in sync with "What the fish config changes" in README.md
    type -q eza; and alias ls='eza --icons --group-directories-first'
    type -q eza; and alias ll='eza -l --icons --git --group-directories-first'
    type -q bat; and alias cat='bat --paging=never'
    if type -q mamba
        alias ma='mamba activate'
        alias ms='mamba search'
    end
end

test -f $HOME/.config/fish/local.fish; and source $HOME/.config/fish/local.fish

# --- zellij autostart: only in WezTerm, never nested ---
if status is-interactive; and type -q zellij; and not set -q ZELLIJ; and test "$TERM_PROGRAM" = WezTerm
    exec zellij attach -c main
end
