# tmux AI activity summary

live activity summary in the tmux status bar, powered by fireworks (kimi k2.6).
shows what's actually happening across all panes in the attached session.

## what it does

bottom-right of the tmux status bar shows a one-line summary like:

```
3x opencode on openlinear (provenance middleware, queue signing) reading schema.prisma
```

regenerates every 5 minutes via a background daemon. manual refresh: `Ctrl+a S`.

## files

| path | purpose |
|---|---|
| `~/.local/bin/tmux-ai-summary` | generates one summary for a given session |
| `~/.local/bin/tmux-summary-daemon` | loops every 5min, refreshes all sessions |
| `~/.local/bin/tmux-ai-rename` | renames the active session via AI (manual only, `Ctrl+a A`) |
| `~/.tmux.conf` | wires hooks, keybinds, status bar |
| `~/.config/fireworks/key` | fireworks API key (chmod 600) |
| `~/.cache/tmux-summary.txt` | mirror of latest summary for the attached session |
| `~/.cache/tmux-summary-<session>.txt` | per-session summary cache |
| `~/.cache/tmux-ai-summary.log` | daemon + summary log for debugging |
| `~/.cache/tmux-ai-rename.log` | rename log for debugging |

## how it works

1. `client-attached` hook fires when you attach to tmux.
2. hook launches `tmux-summary-daemon` (single-instance via `flock`).
3. daemon loops every 5min:
   - lists all panes in every session
   - captures last 10 lines of each pane + current command + cwd
   - sends to kimi k2.6 with a tight prompt
   - parses the model's reasoning out (kimi thinks out loud)
   - writes summary to file and pushes to tmux `@summary` user option
4. status bar reads `#{@summary}` and renders it.

## why `@summary` user option instead of `#(cat file)`

tmux 3.6a with `default-shell=/usr/bin/fish` silently fails to execute
`#(...)` shell substitutions in status format strings. confirmed broken
for `#(date)`, `#(echo hello)`, etc. workaround: daemon pushes value
into a tmux user option, which always renders cleanly.

if you ever fix this by setting `default-shell=/bin/bash`, you can switch
back to `#(cat ~/.cache/tmux-summary.txt)` if preferred.

## keybinds

| key | action |
|---|---|
| `Ctrl+a S` | regenerate summary for current session |
| `Ctrl+a A` | rename current session via AI |
| `Ctrl+a r` | reload `~/.tmux.conf` |

## cost

kimi k2.6 on fireworks is a reasoning model. each summary burns ~2k output
tokens (mostly the model's internal thinking).

- per refresh: ~$0.007
- at 5min interval, 8hr/day: ~$0.67/day, ~$20/month
- if you want cheaper, swap the model in `tmux-ai-summary`:

  ```bash
  MODEL="${FIREWORKS_MODEL:-accounts/fireworks/models/qwen3-coder-30b-a3b-instruct}"
  ```

  drops cost ~30x (~$0.60/month) but quality of summaries drops too.

## config snippets

### in `~/.tmux.conf`

```tmux
# status bar: peachy summary on the right, before clock
set -g status-interval 10
set -g status-right-length 140
set -g status-right "#[fg=#FFCFA8]#{@summary} #[fg=#505050]│ #[fg=#CCCCCC,bg=#232323]  %H:%M #[fg=#FF8080,bg=#232323]#[fg=#101010,bg=#FF8080,bold]  %d-%b-%y "

# AI rename (manual only)
bind A run-shell -b "~/.local/bin/tmux-ai-rename >/dev/null 2>&1 ; tmux display-message 'AI rename queued…'"

# AI summary daemon: auto-start on attach, single-instance
set-hook -g client-attached "run-shell -b 'pgrep -f tmux-summary-daemon >/dev/null || setsid -f ~/.local/bin/tmux-summary-daemon </dev/null >/dev/null 2>&1'"
bind S run-shell -b "~/.local/bin/tmux-ai-summary >/dev/null 2>&1 ; tmux display-message 'summary refreshing…'"
```

### environment overrides

| var | default | purpose |
|---|---|---|
| `FIREWORKS_API_KEY` | reads `~/.config/fireworks/key` | API auth |
| `FIREWORKS_MODEL` | `accounts/fireworks/models/kimi-k2p6` | switch model |
| `TMUX_SUMMARY_INTERVAL` | `300` | daemon refresh seconds |
| `FIREWORKS_KEY_FILE` | `~/.config/fireworks/key` | alt key path |

## troubleshooting

### summary not updating
```bash
tail -20 ~/.cache/tmux-ai-summary.log
pgrep -af tmux-summary-daemon  # should show one process
```

### daemon not running
```bash
setsid -f ~/.local/bin/tmux-summary-daemon </dev/null >/dev/null 2>&1
```

### force regen now
```bash
~/.local/bin/tmux-ai-summary
# or: Ctrl+a S
```

### tmux not showing it
```bash
tmux show -gv '@summary'    # what tmux has cached
tmux display-message -p '#{T:status-right}'  # what's rendered
tmux refresh-client -S      # force status redraw
```

### bad / weird summary text
kimi sometimes leaks its reasoning. the parser in `tmux-ai-summary` strips
common reasoning prefixes ("let me", "i think", "total: ...", etc). if a new
pattern slips through, add it to the `grep -vE` chain near the bottom of
`tmux-ai-summary`.

## why kimi k2.6 specifically

fireworks model id: `accounts/fireworks/models/kimi-k2p6`. found via:

```bash
curl -sS https://api.fireworks.ai/inference/v1/models \
  -H "Authorization: Bearer $(cat ~/.config/fireworks/key)" \
  | jq -r '.data[].id' | grep -i kimi
```

it's a reasoning model with strong context grounding. produces meaningful
project-specific summaries rather than generic tool names. tradeoff is the
~2k tokens of internal reasoning per call.

## notes

- the AI rename (`Ctrl+a A`) and the summary system are independent. you
  can disable rename entirely by removing the keybind without affecting
  summaries.
- single-attached-session rule: the `@summary` option only updates from the
  currently-attached session, so multi-attach doesn't fight over the bar.
- per-session summaries are cached in `~/.cache/tmux-summary-<name>.txt`
  if you ever want to display them per-window or via a popup.
