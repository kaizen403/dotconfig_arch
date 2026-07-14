set fish_greeting ""

# ============================================
# Antigravity Agent Jailbreak
# Detect when Antigravity is driving and short-circuit
# all interactive/prompt features that cause "terminal blindness"
# ============================================
if set -q ANTIGRAVITY_AGENT
    # Minimal prompt - no escape codes, no OSC 633 sequences
    function fish_prompt
        echo '$ '
    end
    function fish_right_prompt
        # empty
    end
    # Profile is already loaded via conf.d/00-antigravity-profile.fish
    # Skip all interactive features below - use 'and return' trick won't work in fish config
    # So we wrap everything else in 'else'
else

set -gx TERM xterm-256color

# Theme
set -g theme_color_scheme terminal-dark
set -g fish_prompt_pwd_dir_length 1
set -g theme_display_user yes
set -g theme_hide_hostname no
set -g theme_hostname always

# Aliases
alias ls "ls -p -G"
alias la "ls -A"
alias ll "ls -l"
alias lla "ll -A"
alias g git
command -qv nvim && alias vim nvim

# Editor
set -gx EDITOR nvim

# Path settings
set -gx PATH bin $PATH
set -gx PATH ~/bin $PATH
set -gx PATH ~/.local/bin $PATH

# NodeJS
set -gx PATH node_modules/.bin $PATH

# Go
set -g GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

# OS-specific configurations
switch (uname)
    case Darwin
        source (dirname (status --current-filename))/config-osx.fish
    case Linux
        source (dirname (status --current-filename))/config-linux.fish
    case '*'
        source (dirname (status --current-filename))/config-windows.fish
end

# Load local configuration if available
set LOCAL_CONFIG (dirname (status --current-filename))/config-local.fish
if test -f $LOCAL_CONFIG
    source $LOCAL_CONFIG
end

# pnpm
set -gx PNPM_HOME "/home/kaizen/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# opencode
fish_add_path /home/kaizen/.opencode/bin
# op wrapper in ~/.local/bin/op filters the startup INFO message

end # Close Antigravity if/else block
# Load API keys from gitignored secrets file
if test -f ~/.config/fish/.secrets.fish
    source ~/.config/fish/.secrets.fish
end
alias codex-desktop="~/codex-desktop-linux/codex-app/start.sh"

# cyberstrike
fish_add_path /home/kaizen/.cyberstrike/bin

# Morph MCP key loaded from .secrets.fish above
