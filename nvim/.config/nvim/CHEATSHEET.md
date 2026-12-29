# Neovim Keybind Cheatsheet

**Leader key = `Space`** (localleader = `\`). So "`<leader>ff`" means: press `Space`, then `f`, then `f`.

New to Vim? Skim **Vim Essentials** first, then the rest is this config's own bindings, grouped by the prefix you press after `Space`.

---

## Vim Essentials (built-in, not this config)

| Key | Does |
|---|---|
| `i` / `a` | Insert before / after cursor |
| `Esc` | Back to Normal mode (also clears search highlight here) |
| `h j k l` | Left / Down / Up / Right |
| `w` / `b` | Next / previous word |
| `0` / `$` | Start / end of line |
| `gg` / `G` | Top / bottom of file |
| `{` / `}` | Previous / next paragraph |
| `v` / `V` / `Ctrl-v` | Visual / line / block select |
| `y` / `d` / `c` | Yank (copy) / delete / change |
| `p` / `P` | Paste after / before |
| `u` / `Ctrl-r` | Undo / redo |
| `/text` then `n`/`N` | Search, next / previous match |
| `:w` / `:q` / `:wq` | Save / quit / save+quit |
| `.` | Repeat last change |

> Motions combine with operators: `dw` delete word, `ci"` change inside quotes, `yap` yank a paragraph.

---

## Movement & editing (this config)

| Key | Action |
|---|---|
| `j` / `k` | Down / up (respects wrapped lines) |
| `Alt-h/j/k/l` | Move between splits **and tmux panes** |
| `Ctrl-s` | Save file (works in any mode) |
| `<leader>j` / `<leader>k` | Move current line / selection down / up |
| `J` / `K` (visual) | Move the selection down / up |
| `<` / `>` (visual) | Indent left / right, keep selection |
| `n` / `N` | Next / prev search result (centered) |
| `Ctrl-Up/Down/Left/Right` | Resize the current split |

### Smooth scrolling (mini.animate)

- Scrolling is animated over 100 ms by mini.animate.

| Key | Action |
|---|---|
| `Ctrl-u` / `Ctrl-d` | Half page **up** / **down** |
| `Ctrl-b` / `Ctrl-f` | Full page **up** / **down** |
| `Ctrl-y` / `Ctrl-e` | Nudge view up / down (cursor stays) |
| `zz` / `zt` / `zb` | Center / top / bottom the cursor line |

---

## `<leader>f` — Find (fzf-lua)

| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>pf` | Find **git** files |
| `<leader>fg` | Live grep (search text in project) |
| `<leader>fG` | Live grep, including hidden files |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>fs` | Grep for a prompt string |
| `<leader>fl` | Find files next to the current file |
| `<leader>ft` | Live grep next to the current file |
| `<leader>fm` | Symbols in current file (functions/classes) |
| `<leader>fn` | New empty file |

> In the fzf window: type to filter, `↑`/`↓` or `Ctrl-j`/`Ctrl-k` to move, `Enter` opens, `Ctrl-q` sends all matches to the quickfix list. In `<leader>fb`, the current buffer is pinned at the top (so `Enter` jumps straight to your previous buffer) and `Ctrl-x` closes the highlighted buffer.

---

## `<leader>v` — Files / explorer (oil)

| Key | Action |
|---|---|
| `<leader>vv` | Open parent directory as an editable buffer |
| `<leader>vf` | Open the file explorer in a floating window |
| `<leader>vi` | Show info about the file under the cursor |

**Inside an oil buffer:** edit it like text (rename/delete/move by editing lines, then `:w`).
| Key | Action |
|---|---|
| `Enter` | Open file/dir under cursor · `-` go to parent |
| `Ctrl-p` | Preview · `Ctrl-t` open in tab · `Ctrl-c` close |
| `H` | Toggle hidden files · `g?` help · `R` refresh |
| `` ` `` | `cd` into dir · `gx` open externally |

---

## Code / LSP (works once the language server is running)

| Key | Action |
|---|---|
| `K` | Hover docs for symbol under cursor |
| `gd` / `gD` | Go to definition / declaration |
| `gi` | Go to implementation |
| `gr` | Find references |
| `<leader>rn` | Rename symbol (project-wide) |
| `<leader>ca` | Code action (quick fixes, imports…) |
| `<leader>gf` | Format buffer |
| `<leader>cd` | Show diagnostics for the line |
| `]d` / `[d` | Next / previous diagnostic |
| `]e` / `[e` | Next / previous **error** |
| `]w` / `[w` | Next / previous **warning** |

### Completion menu (Insert mode)
| Key | Action |
|---|---|
| `Ctrl-Space` | Trigger completion |
| `Ctrl-j` / `Ctrl-k` | Next / previous item |
| `Tab` / `Shift-Tab` | Next / prev item, or jump snippet placeholder |
| `Enter` | Confirm selection |
| `Ctrl-b` / `Ctrl-f` | Scroll docs popup |
| `Ctrl-e` | Close the menu |

---

## `<leader>h` — Git (gitsigns) & `<leader>d`

| Key | Action |
|---|---|
| `]h` / `[h` | Next / previous change (hunk) |
| `<leader>hs` | Stage hunk (or selection in visual) |
| `<leader>hr` | Reset hunk (or selection) |
| `<leader>hS` / `<leader>hR` | Stage / reset whole buffer |
| `<leader>hb` | Blame current line (full) |
| `<leader>hB` | Toggle inline line-blame |
| `<leader>hd` / `<leader>hD` | Diff against index / last commit |
| `<leader>dv` | Toggle Diffview (full diff UI) |
| `ih` | "inside hunk" text object (e.g. `dih`, `vih`) |

---

## `<leader>t` — Tests (neotest, Go + Java)

| Key | Action |
|---|---|
| `<leader>tr` | Run nearest test |
| `<leader>tp` | Run all tests in the file |
| `<leader>tb` | Debug nearest test (via dap) |
| `<leader>ts` | Stop running tests |
| `<leader>tv` | Toggle the test summary panel |
| `<leader>to` / `<leader>tO` | Show test output / and jump into it |
| `<leader>tt` | Run a specific Go testify-suite method (prompts) |

## `<leader>d` — Debug (nvim-dap)

| Key | Action |
|---|---|
| `<leader>dt` | Toggle breakpoint |
| `<leader>dc` | Start / continue debugging |

---

## Java only (in `.java` buffers)

| Key | Action |
|---|---|
| `<leader>co` | Organize imports |
| `<leader>crv` | Extract variable (works on visual selection too) |
| `<leader>crc` | Extract constant |
| `<leader>crm` | Extract method (visual) |

## C / C++ only (in `.c`/`.cpp`/`.h`/`.hpp` buffers)

| Key | Action |
|---|---|
| `<leader>ch` | Switch between header and source file (`clangd`) |

> Install `codelldb` via `:MasonInstall codelldb` for C/C++ debugging (`<leader>dt` / `<leader>dc`).

---

## Editing helpers

| Key | Action | Plugin |
|---|---|---|
| `gcc` | Toggle comment on line | Comment.nvim (also built-in) |
| `gc` + motion | Comment a motion (e.g. `gcap`) / selection | Comment.nvim |
| `sa` + motion / `sa` (visual) | Add a surrounding pair | mini.surround |
| `sd` + character | Delete a surrounding pair | mini.surround |
| `sr` + old + new character | Replace a surrounding pair | mini.surround |
| `sf` / `sF` + character | Find a surrounding pair right / left | mini.surround |
| `sh` + character | Highlight a surrounding pair | mini.surround |
| `<leader>ut` / `<leader>uf` | Undo-tree: toggle / focus | undotree |

### Automatic editing and visual guides (mini.nvim)

| Feature | Behavior |
|---|---|
| Pairs | Typing brackets or quotes inserts and manages the matching character |
| `a` / `i` text objects | Extended around/inside targets for brackets, quotes, arguments, functions, tags, and more |
| Cursor word | Underlines other occurrences of the word under the cursor |
| Indent scope | Draws an animated `│` for the active indentation scope |
| Trailing spaces | Highlights unnecessary whitespace at the end of lines |
| Icons | Supplies file-type icons to plugins such as Oil and render-markdown |

### Directory sessions (mini.sessions)

| Command | Action |
|---|---|
| `:lua MiniSessions.write(".session")` | Create or update `.session` in the current directory |
| `:lua MiniSessions.read(".session")` | Read the current directory's `.session` |
| `:lua MiniSessions.delete(".session")` | Delete the current directory's `.session` |

When Neovim starts without file arguments, an existing `.session` is restored automatically. A session that has been read is written again when Neovim exits.

## Bookmarks (arrow)

| Key | Action |
|---|---|
| `~` | Open the **global** bookmarks menu |
| `m` | Open the **per-buffer** bookmarks menu (⚠ overrides Vim's set-mark `m`) |

---

## Windows, buffers, tabs, misc

| Key | Action |
|---|---|
| `<leader>-` / `<leader>\|` | Split below / right |
| `<leader>wd` / `<leader>ww` | Close split / go to other split |
| `<leader><tab><tab>` | New tab |
| `<leader><tab>]` / `<leader><tab>[` | Next / previous tab |
| `<leader><tab>d` / `<leader><tab>o` | Close tab / close other tabs |
| `Ctrl-6` | Toggle between current and previous buffer |
| `]b` / `[b` | Next / previous buffer (`]B` / `[B` for last / first) |
| `:ls` | List all open buffers |
| `<leader>bd` | Delete (close) buffer |
| `<leader>xq` / `<leader>xl` | Open quickfix / location list |
| `]q` / `[q` | Next / previous quickfix item |
| `<leader>uw` / `<leader>us` / `<leader>ul` | Toggle wrap / spell / line numbers |
| `<leader>ur` | Clear search highlight + redraw |
| `<leader>qq` | Quit all |

## Plugin & theme management

| Key / Command | Action |
|---|---|
| `<leader>nt` | Cycle colorscheme (catppuccin → tokyonight → accent → rose-pine) |
| `<leader>pu` | Update all plugins (`vim.pack.update()`) |
| `<leader>pl` | List installed plugins |
| `:Mason` | Manage LSP servers / tools |
| `:checkhealth` | Diagnose config problems |

---

### How to explore on your own
- There's no which-key popup, so to see what's bound run `:nmap <leader>` (all normal-mode leader maps) or `:map` (everything). `:verbose nmap <key>` also tells you *which file* set a mapping.
- Every binding above lives in `lua/config/keymaps.lua` (core) or the matching `lua/plugins/<name>.lua` file — open one to tweak.
