# Environment Profile for Antigravity Agent
# Pure environment setup - no interactive fluff, no escape codes
# This file is sourced when ANTIGRAVITY_AGENT is detected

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

# pnpm
set -gx PNPM_HOME "/home/kaizen/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
  set -gx PATH "$PNPM_HOME" $PATH
end

# opencode
fish_add_path /home/kaizen/.opencode/bin

# Rust/Cargo (if you use it)
if test -f "$HOME/.cargo/env.fish"
    source "$HOME/.cargo/env.fish"
end
