# Neovim Keybinding Reference

> **Config**: LazyVim + custom plugins · **Leader**: `Space` · **LocalLeader**: `\`
> **Theme**: Owlet Charcoal · **Last updated**: March 2026

---

## How to Read This

| Symbol | Meaning |
|--------|---------|
| `⎵` | Space (Leader key) |
| `⌃` | Ctrl |
| `⇧` | Shift |
| `⏎` | Enter / Return |
| `⎋` | Escape |
| `n` | Normal mode |
| `v` | Visual mode |
| `i` | Insert mode |
| `c` | Command mode |
| `→` | results in / does |

---

## 1 · DAILY ESSENTIALS

_The muscle memory. You use these every single session._

### Movement

| Key | What It Does |
|-----|--------------|
| `h` `j` `k` `l` | Left / Down / Up / Right |
| `w` | Jump forward one word |
| `b` | Jump backward one word |
| `e` | Jump to end of word |
| `0` | Jump to start of line |
| `$` | Jump to end of line |
| `^` | Jump to first non-blank character |
| `gg` | Jump to top of file |
| `G` | Jump to bottom of file |
| `{` `}` | Jump paragraph up / down |
| `%` | Jump to matching bracket |
| `f{char}` | Jump to next {char} on line |
| `F{char}` | Jump to previous {char} on line |
| `t{char}` | Jump to just before next {char} |
| `⇧ Up` | Jump 10 lines up |
| `⇧ Down` | Jump 10 lines down |
| `⌃u` | Half-page up (smooth scroll via Neoscroll) |
| `⌃d` | Half-page down (smooth scroll via Neoscroll) |
| `⌃b` | Full page up (smooth scroll) |
| `⌃f` | Full page down (smooth scroll) |
| `zt` | Scroll current line to top |
| `zz` | Scroll current line to center |
| `zb` | Scroll current line to bottom |
| `⌃o` | Jump back in jumplist |
| `⌃m` | Jump forward in jumplist |

> **Discipline mode active**: Pressing `h` `j` `k` `l` `+` `-` more than 10 times without a count triggers a warning. Use counts! (`5j` not `jjjjj`)

### Editing

| Key | Mode | What It Does |
|-----|------|--------------|
| `i` | n | Insert before cursor |
| `a` | n | Insert after cursor |
| `I` | n | Insert at start of line |
| `A` | n | Insert at end of line |
| `o` | n | New line below, enter insert |
| `O` | n | New line above, enter insert |
| `⎵ o` | n | New line below (no comment continuation) |
| `⎵ O` | n | New line above (no comment continuation) |
| `x` | n | Delete character (doesn't touch register) |
| `dd` | n | Delete line |
| `yy` | n | Yank (copy) line |
| `p` | n | Paste after cursor |
| `P` | n | Paste before cursor |
| `u` | n | Undo |
| `⌃r` | n | Redo |
| `.` | n | Repeat last change |
| `cc` | n | Change entire line |
| `ciw` | n | Change inner word |
| `ci"` | n | Change inside quotes |
| `dw` | n | Delete word backwards (custom) |
| `⌃a` | n | Select all text in file |
| `+` | n | Increment number under cursor |
| `-` | n | Decrement number under cursor |
| `⌃a` / `⌃x` | n | Smart increment / decrement (Dial.nvim — dates, booleans, hex, etc.) |

### Register-Safe Operations

_These delete/change/paste without overwriting your yank register._

| Key | Mode | What It Does |
|-----|------|--------------|
| `⎵ p` | n/v | Paste from yank register (register 0) |
| `⎵ P` | n | Paste before from yank register |
| `⎵ d` | n/v | Delete without touching registers |
| `⎵ D` | n/v | Delete to end of line, no registers |
| `⎵ c` | n/v | Change without touching registers |
| `⎵ C` | n/v | Change to end of line, no registers |

### Files & Buffers

| Key | What It Does |
|-----|--------------|
| `⎵ ⎵` | Find files (Telescope) |
| `;f` | Find files (Telescope, alternate) |
| `⎵ ,` | Switch buffer |
| `\` | List open buffers (Telescope) |
| `⎵ e` | Open file explorer (Neo-tree) |
| `-` | Open parent directory (Oil.nvim) |
| `sf` | Browse files (Telescope file browser) |
| `:w` | Save file |
| `:q` | Quit |
| `Q` | Smart quit — closes window/tab, or quits Neovim |

### Search

| Key | What It Does |
|-----|--------------|
| `/` | Search forward |
| `?` | Search backward |
| `n` | Next search result |
| `N` | Previous search result |
| `*` | Search word under cursor (forward) |
| `#` | Search word under cursor (backward) |
| `⎵ /` | Grep across project (LazyVim) |
| `;r` | Live grep (Telescope) |
| `;;` | Resume last Telescope picker |

---

## 2 · WINDOWS, TABS & SPLITS

_Managing your workspace layout._

### Splits

| Key | What It Does |
|-----|--------------|
| `ss` | Horizontal split |
| `sv` | Vertical split |
| `sh` | Move focus → left window |
| `sj` | Move focus → below window |
| `sk` | Move focus → above window |
| `sl` | Move focus → right window |
| `⌃w <Left>` | Make window narrower |
| `⌃w <Right>` | Make window wider |
| `⌃w <Up>` | Make window taller |
| `⌃w <Down>` | Make window shorter |
| `⌃w =` | Equalize window sizes |
| `⌃w o` | Close all other windows |

### Tabs & Buffers

| Key | What It Does |
|-----|--------------|
| `te` | Open new tab |
| `Tab` | Next buffer/tab |
| `⇧ Tab` | Previous buffer/tab |
| `⎵ bd` | Delete buffer (LazyVim) |
| `⎵ bD` | Delete buffer + window (LazyVim) |

---

## 3 · TELESCOPE & SEARCH

_Find anything, anywhere._

| Key | What It Does |
|-----|--------------|
| `;f` | Find files |
| `;r` | Live grep (search text across project) |
| `\` | List open buffers |
| `;t` | Search help tags |
| `;;` | Resume last picker |
| `;e` | List diagnostics |
| `;s` | Treesitter symbols |
| `sf` | File browser |
| `⎵ fP` | Find LazyVim plugin spec file |
| `⎵ /` | Grep (root dir) |
| `⎵ :` | Command history |
| `⎵ s"` | Search registers |
| `⎵ sa` | Auto commands |
| `⎵ sc` | Command history |
| `⎵ sC` | Search commands |
| `⎵ sd` | Document diagnostics |
| `⎵ sD` | Workspace diagnostics |
| `⎵ sg` | Grep |
| `⎵ sh` | Help pages |
| `⎵ sk` | Keymaps |
| `⎵ sm` | Jump to mark |
| `⎵ sR` | Resume |
| `⎵ sw` | Search word under cursor |
| `⎵ st` | Todo comments |
| `⎵ sT` | Todo/Fix/Fixme comments |

### Inside Telescope File Browser

| Key | What It Does |
|-----|--------------|
| `N` | Create new file |
| `h` | Go to parent directory |
| `/` | Search / filter |
| `⌃u` / `⌃d` | Scroll preview up/down |
| `PageUp` / `PageDown` | Scroll results |

---

## 4 · LSP & CODE INTELLIGENCE

_Your IDE features._

### Navigation

| Key | What It Does |
|-----|--------------|
| `gd` | Go to definition (via Telescope) |
| `gD` | Go to declaration |
| `gr` | Go to references |
| `gI` | Go to implementation |
| `gy` | Go to type definition |
| `K` | Hover documentation |
| `gK` | Signature help |
| `⌃j` | Jump to next diagnostic |
| `[d` / `]d` | Previous / next diagnostic |

### Actions

| Key | What It Does |
|-----|--------------|
| `⎵ ca` | Code action |
| `⎵ cA` | Source action |
| `⎵ cr` | Rename symbol |
| `⎵ cf` | Format document/selection |
| `⎵ cl` | LSP info |
| `⎵ cm` | Open Mason (manage LSP servers) |
| `⎵ i` | Toggle inlay hints |

### Diagnostics (Trouble)

| Key | What It Does |
|-----|--------------|
| `⎵ xx` | Toggle diagnostics panel |
| `⎵ xX` | Toggle buffer diagnostics |
| `⎵ cs` | Symbols panel (Trouble) |
| `⎵ cl` | LSP definitions/references (Trouble) |
| `⎵ xL` | Location list |
| `⎵ xQ` | Quickfix list |
| `⎵ cs` | Symbols outline (toggle) |

---

## 5 · CODE EDITING

_Write code faster._

### Comments

| Key | Mode | What It Does |
|-----|------|--------------|
| `gc` | n/v | Toggle comment (linewise) |
| `gcc` | n | Toggle comment current line |
| `gbc` | n | Toggle block comment |
| `⎵ cc` | n | Generate docstring (Neogen) |

### Surround (nvim-surround)

| Key | Mode | What It Does |
|-----|------|--------------|
| `ys{motion}{char}` | n | Add surround — e.g. `ysiw"` wraps word in `"` |
| `ds{char}` | n | Delete surround — e.g. `ds"` removes `"` |
| `cs{old}{new}` | n | Change surround — e.g. `cs"'` changes `"` to `'` |
| `S{char}` | v | Surround selection — e.g. `S)` wraps in `()` |

**Common surrounds**: `"` `'` `` ` `` `(` `)` `[` `]` `{` `}` `<` `>` `t` (HTML tag)

### Split / Join (TreeSJ)

| Key | What It Does |
|-----|--------------|
| `⎵ m` | Toggle split/join (smart) |
| `⎵ j` | Join (multiline → single line) |
| `⎵ s` | Split (single line → multiline) |

### Refactoring

| Key | Mode | What It Does |
|-----|------|--------------|
| `⎵ r` | v | Select refactoring action |
| `⎵ r` | n | Replace hex color with HSL |

### Text Objects (Built-in)

| Key | What It Does |
|-----|--------------|
| `iw` / `aw` | Inner/around word |
| `is` / `as` | Inner/around sentence |
| `ip` / `ap` | Inner/around paragraph |
| `i"` / `a"` | Inner/around double quotes |
| `i'` / `a'` | Inner/around single quotes |
| `i(` / `a(` | Inner/around parentheses |
| `i{` / `a{` | Inner/around braces |
| `i[` / `a[` | Inner/around brackets |
| `it` / `at` | Inner/around HTML tag |
| `if` / `af` | Inner/around function (Treesitter) |
| `ic` / `ac` | Inner/around class (Treesitter) |

---

## 6 · NAVIGATION HELPERS

### Harpoon (Pinned Files)

_Pin your most-used files and jump between them instantly._

| Key | What It Does |
|-----|--------------|
| `⎵ a` | Add current file to Harpoon |
| `⌃e` | Open Harpoon quick menu |
| `⌃1` | Jump to Harpoon slot 1 |
| `⌃2` | Jump to Harpoon slot 2 |
| `⌃3` | Jump to Harpoon slot 3 |
| `⌃4` | Jump to Harpoon slot 4 |
| `⌃⇧ P` | Previous Harpoon item |
| `⌃⇧ N` | Next Harpoon item |

### Todo Comments

| Key | What It Does |
|-----|--------------|
| `]t` | Jump to next TODO comment |
| `[t` | Jump to previous TODO comment |
| `⎵ st` | Search all TODOs (Telescope) |
| `⎵ sT` | Search TODO/FIX/FIXME (Telescope) |

### Bracket Navigation (mini.bracketed)

_Jump between things using `[` (previous) and `]` (next)._

| Key Pair | What It Navigates |
|----------|-------------------|
| `[b` / `]b` | Buffer |
| `[c` / `]c` | Comment block |
| `[x` / `]x` | Git conflict marker |
| `[d` / `]d` | Diagnostic |
| `[f` / `]f` | File on disk |
| `[i` / `]i` | Indent change |
| `[j` / `]j` | Jump in jumplist |
| `[l` / `]l` | Location list item |
| `[o` / `]o` | Old file (recent) |
| `[n` / `]n` | Treesitter node |
| `[u` / `]u` | Undo state |
| `[t` / `]t` | Todo comment |

---

## 7 · GIT

| Key | What It Does |
|-----|--------------|
| `⎵ gb` | Git blame (line-by-line) |
| `⎵ go` | Open file/folder in Git repo (browser) |
| `⎵ gd` | Open Diffview (full diff) |
| `⎵ gh` | Open file history (Diffview) |
| `⎵ gg` | Lazygit (LazyVim default) |
| `⎵ gG` | Lazygit (cwd) |
| `⎵ gs` | Git status (Telescope) |
| `⎵ gc` | Git commits (Telescope) |
| `⎵ gB` | Git branches (Telescope) |
| `]h` / `[h` | Next / prev git hunk (LazyVim/gitsigns) |
| `⎵ ghs` | Stage hunk |
| `⎵ ghr` | Reset hunk |
| `⎵ ghp` | Preview hunk |
| `⎵ ghb` | Blame line |

---

## 8 · AI ASSISTANTS

### Avante (Primary AI)

_AI-powered code editing with OpenAI Codex._

| Key | Mode | What It Does |
|-----|------|--------------|
| `⎵ aa` | n | Ask Avante AI |
| `⎵ ae` | n | Edit with Avante |
| `⎵ ar` | n | Refresh Avante |
| `co` | n | Accept our diff |
| `ct` | n | Accept their diff |
| `ca` | n | Accept all their diffs |
| `cb` | n | Accept both diffs |
| `cc` | n | Accept diff at cursor |
| `]]` / `[[` | n | Next / previous suggestion |
| `⏎` | n | Submit prompt |
| `⌃s` | i | Submit prompt (insert mode) |

### Copilot Chat

| Key | Mode | What It Does |
|-----|------|--------------|
| `⎵ ac` | n | Toggle Copilot Chat window |
| `⎵ ae` | n/v | Explain code |
| `⎵ at` | n/v | Generate tests |
| `⎵ af` | n/v | Fix code |
| `⎵ ao` | n/v | Optimize code |
| `⎵ ad` | n/v | Generate docs |
| `⎵ ar` | n/v | Review code |
| `⎵ aa` | n/v | Ask Copilot (prompt) |
| `⎵ am` | n | Change Copilot model |

> **Note**: `⎵ aa`, `⎵ ae`, and `⎵ ar` are mapped by both Avante and Copilot Chat. Avante takes priority.

#### Inside Copilot Chat Window

| Key | What It Does |
|-----|--------------|
| `⌃Space` | Toggle sticky prompt |
| `q` | Close chat |
| `⌃c` | Cancel current response |
| `⌃l` | Reset chat |
| `⏎` | Submit prompt |
| `⌃s` | Submit prompt |
| `⌃y` | Accept diff |
| `gy` | Yank diff |
| `gd` | Show diff |
| `gp` | Show system prompt |
| `gs` | Show user selection |

### 99 AI Agent (ThePrimeagen)

| Key | Mode | What It Does |
|-----|------|--------------|
| `⎵ 9f` | n | AI fill in function body |
| `⎵ 9v` | v | Send selection to AI for editing |
| `⎵ 9s` | n | Stop all pending AI requests |
| `⎵ 9l` | n | View AI request logs |
| `⎵ 9[` | n | Previous request log |
| `⎵ 9]` | n | Next request log |

---

## 9 · OIL.NVIM (File Manager)

_Opened with `-`. Edit files like a buffer._

| Key | What It Does |
|-----|--------------|
| `-` | Open parent directory / go up |
| `⏎` | Open file or directory |
| `⌃v` | Open in vertical split |
| `⌃s` | Open in horizontal split |
| `⌃t` | Open in new tab |
| `⌃p` | Preview file |
| `⌃c` | Close Oil |
| `⌃r` | Refresh |
| `_` | Open cwd |
| `` ` `` | `:cd` to current directory |
| `~` | `:cd` to home |
| `gs` | Change sort |
| `gx` | Open in system app |
| `g.` | Toggle hidden files |
| `g?` | Show help |

---

## 10 · UI & FOCUS

| Key | What It Does |
|-----|--------------|
| `⎵ z` | Toggle Zen Mode (distraction-free) |
| `⎵ u` | Toggle Undotree (visual undo history) |
| `⎵ fml` | Make it rain! (cellular automaton animation) |
| `⎵ dc` | Hatch a 🐈 cat |
| `⎵ dk` | Cook (remove) a cat |
| `⎵ da` | Cook all cats |

---

## 11 · LAZYVIM DEFAULTS

_These come with LazyVim out of the box._

### General

| Key | What It Does |
|-----|--------------|
| `⎵` | Show which-key (wait for popup) |
| `⎵ l` | Lazy plugin manager |
| `⎵ fn` | New file |
| `⎵ qq` | Quit all |
| `⎵ ur` | Redraw / clear search highlights |
| `⎵ ul` | Toggle line numbers |
| `⎵ uL` | Toggle relative line numbers |
| `⎵ uw` | Toggle word wrap |
| `⎵ us` | Toggle spell check |
| `⎵ ud` | Toggle diagnostics |
| `⎵ uc` | Toggle conceal |
| `⎵ uf` | Toggle format on save |
| `⎵ uF` | Toggle format on save (global) |
| `⎵ ut` | Toggle treesitter highlight |

### Terminal

| Key | What It Does |
|-----|--------------|
| `⎵ ft` | Float terminal (root dir) |
| `⎵ fT` | Float terminal (cwd) |
| `⌃/` | Toggle terminal |
| `⎋⎋` | Enter normal mode in terminal |

### Sessions (Persistence)

| Key | What It Does |
|-----|--------------|
| `⎵ qs` | Restore session |
| `⎵ ql` | Restore last session |
| `⎵ qd` | Don't save current session |

---

## 12 · VISUAL MODE

| Key | What It Does |
|-----|--------------|
| `v` | Enter visual (character) mode |
| `V` | Enter visual (line) mode |
| `⌃v` | Enter visual (block) mode |
| `>` | Indent selection |
| `<` | Unindent selection |
| `J` | Move selected lines down (LazyVim) |
| `K` | Move selected lines up (LazyVim) |
| `gv` | Reselect last visual selection |
| `o` | Jump to other end of selection |

---

## 13 · INSERT MODE

| Key | What It Does |
|-----|--------------|
| `⎋` | Exit insert mode |
| `jk` or `jj` | Exit insert mode (if mapped) |
| `⌃w` | Delete word backwards |
| `⌃u` | Delete to start of line |
| `⌃h` | Backspace |
| `⌃t` | Indent line |
| `⌃d` | Unindent line |
| `⌃o` | Execute one normal-mode command |
| `⇧ Up` | Jump 10 lines up |
| `⇧ Down` | Jump 10 lines down |

---

## 14 · COMMAND LINE

| Key | What It Does |
|-----|--------------|
| `:` | Enter command mode |
| `⎵ :` | Command history (Telescope) |
| `:w` | Save |
| `:q` | Quit |
| `:wq` | Save and quit |
| `:qa` | Quit all |
| `:%s/old/new/g` | Find and replace in file |
| `:noh` | Clear search highlights |
| `⎵ sk` | Search all keymaps (Telescope) |

---

## 15 · MARKS & REGISTERS

### Marks

| Key | What It Does |
|-----|--------------|
| `m{a-z}` | Set local mark |
| `m{A-Z}` | Set global mark |
| `` `{mark} `` | Jump to mark (exact position) |
| `'{mark}` | Jump to mark (line) |
| `` `. `` | Jump to last edit position |
| `''` | Jump to position before last jump |

### Registers

| Key | What It Does |
|-----|--------------|
| `"0` | Last yank register |
| `"+` | System clipboard |
| `"*` | Primary selection (X11) |
| `"_` | Black hole register (delete nothing) |
| `"/` | Last search pattern |
| `".` | Last inserted text |
| `":` | Last command |
| `⎵ s"` | Browse registers (Telescope) |

---

## 16 · MACROS

| Key | What It Does |
|-----|--------------|
| `q{a-z}` | Start recording macro to register |
| `q` | Stop recording |
| `@{a-z}` | Play macro from register |
| `@@` | Replay last macro |
| `5@a` | Play macro `a` five times |

---

## 17 · FOLDS

| Key | What It Does |
|-----|--------------|
| `za` | Toggle fold under cursor |
| `zA` | Toggle all folds under cursor |
| `zo` | Open fold |
| `zc` | Close fold |
| `zR` | Open all folds |
| `zM` | Close all folds |

---

## Quick Reference Card

### The 20 Keys You'll Use Most

| # | Key | What |
|---|-----|------|
| 1 | `⎵ ⎵` | Find files |
| 2 | `;r` | Grep project |
| 3 | `;f` | Find files (alt) |
| 4 | `⎵ e` | File explorer |
| 5 | `-` | Oil file manager |
| 6 | `gd` | Go to definition |
| 7 | `K` | Hover docs |
| 8 | `⎵ ca` | Code action |
| 9 | `⎵ cr` | Rename symbol |
| 10 | `⎵ /` | Grep root |
| 11 | `⎵ aa` | Ask AI (Avante) |
| 12 | `⎵ a` | Harpoon add |
| 13 | `⌃e` | Harpoon menu |
| 14 | `⎵ gg` | Lazygit |
| 15 | `Tab` | Next buffer |
| 16 | `⇧ Tab` | Prev buffer |
| 17 | `ss` / `sv` | Split h/v |
| 18 | `⎵ z` | Zen mode |
| 19 | `gcc` | Toggle comment |
| 20 | `⎵ p` | Paste (safe) |

---

### Conflict Notes

These keys are mapped by multiple plugins. The last-loaded plugin wins:

| Key | Plugin 1 | Plugin 2 | Winner |
|-----|----------|----------|--------|
| `⎵ aa` | Copilot Chat (Ask) | Avante (Ask) | Avante |
| `⎵ ae` | Copilot Chat (Explain) | Avante (Edit) | Avante |
| `⎵ ar` | Copilot Chat (Review) | Avante (Refresh) | Avante |
| `⎵ cs` | Trouble (Symbols) | Symbols Outline | Last loaded |
| `⌃a` | Select All (keymaps.lua) | Dial Increment (coding.lua) | Dial |

---

_Generated from `~/.config/nvim` config. Run `:Telescope keymaps` to search all active bindings interactively._
