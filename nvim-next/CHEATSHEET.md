# Neovim shortcuts cheat sheet

For the `nvim-next` configuration in this dotfiles repository.

Open this reference with **Space → ?** in Normal mode, or use:

```vim
:execute 'edit ' . fnameescape(stdpath('config') . '/CHEATSHEET.md')
```

**Leader = Space.** Press leader sequences one key at a time: `Space → t → f`.

Use **Normal mode** unless stated otherwise. Press `Esc` to return to Normal mode.

## Configured shortcuts

| Area | Shortcut | Action |
|---|---|---|
| Reference | `Space ?` | Open this cheat sheet |
| Navigation | `Space ff` | Find files |
| Navigation | `Space fg` | Search text across the repository |
| Navigation | `Space fb` | Find and switch buffers |
| Navigation | `Space fs` | Find symbols in the current document |
| Code navigation | `gd` | Go to definition |
| Code navigation | `gr` | Find references |
| Code navigation | `gi` | Go to implementation |
| Documentation | `K` | Show documentation under the cursor |
| Refactoring | `F2` | Rename symbol |
| Refactoring | `Space ca` | Show code actions |
| Code lenses | `Space cl` | Run a code lens, when available |
| Formatting | `Space cf` | Format the current file |
| Formatting | Select text, then `Space cf` | Format selection through Conform; C# currently formats the whole buffer |
| AI | `Space cc` | Toggle GitHub Copilot CLI |
| AI | Select text, then `Space cc` | Add the selection to the Copilot CLI prompt for review before submitting |
| AI | `Space cd` | Toggle Codex CLI |
| AI | `Ctrl-g`, then `j` in Insert mode | Accept the Copilot inline suggestion |
| Diagnostics | `Space e` | Show diagnostic details |
| Diagnostics | `Space q` | Put diagnostics in the quickfix list |
| Search | `Esc` | Clear search highlighting |
| Debugging | `F5` | Start debugging, or continue execution |
| Debugging | `F10` | Step over |
| Debugging | `F11` | Step into |
| Debugging | `Space db` | Toggle breakpoint on the current line |
| Debugging | `Space du` | Toggle debugger panels |
| Debugging | `Space dx` | Terminate the focused debug session |
| C# testing | `Space tn` | Run the nearest test |
| C# testing | `Space tf` | Run tests in the current file |
| C# testing | `Space td` | Debug the nearest test |
| C# testing | `Space ts` | Toggle test summary |
| C# testing | `Space to` | Show output for the position nearest your cursor |

Language-server mappings become available when a language server attaches.

**The current `Space to` mapping uses cursor position.** For output from the last run regardless of cursor position:

```vim
:lua require('neotest').output.open({ last_run = true, enter = true })
```

## File/search pickers

| Shortcut | Action |
|---|---|
| Type text | Filter results |
| `Ctrl-j` / `Ctrl-k` | Next / previous result |
| `Enter` | Open selected result |
| `Ctrl-s` | Open in a horizontal split |
| `Ctrl-v` | Open in a vertical split |
| `Ctrl-t` | Open in a new tab |

## Completion — Insert mode

| Shortcut | Action |
|---|---|
| `Ctrl-Space` | Open completion; show/hide completion documentation |
| `Ctrl-n` / `Ctrl-p` | Next / previous suggestion |
| `Ctrl-y` | Accept selected suggestion |
| `Ctrl-e` | Cancel completion |
| `Ctrl-b` / `Ctrl-f` | Scroll completion documentation up / down |
| `Tab` / `Shift-Tab` | Next / previous snippet placeholder |
| `Ctrl-k` | Show/hide signature help |

## Test summary — Space ts

| Shortcut | Action |
|---|---|
| `Enter` | Expand/collapse selected entry |
| `e` | Expand all |
| `r` | Run selected test, file, or group |
| `d` | Debug selected test or group |
| `O` — uppercase | Show concise result or failure |
| `o` — lowercase | Show full runner output |
| `i` | Jump to test source |
| `u` | Stop selected running tests |
| `J` / `K` | Next / previous failed test |
| `?` | Show summary key bindings |

Full runner output may contain only session messages. Use the summary for pass/fail status and uppercase `O` for concise failure details.

## Essential built-in navigation and editing

| Shortcut | Action |
|---|---|
| `h j k l` | Left, down, up, right |
| `w` / `b` | Next / previous word |
| `0` / `^` / `$` | Start of line / first nonblank / end |
| `gg` / `G` | First / last line |
| `42G` | Go to line 42 |
| `Ctrl-d` / `Ctrl-u` | Half-page down / up |
| `/text` then `Enter` | Search current file |
| `n` / `N` | Next / previous search match |
| `Ctrl-o` / `Ctrl-i` | Back / forward through jump history |
| `i` / `a` | Insert before / after cursor |
| `o` / `O` | Insert a new line below / above |
| `v` / `V` | Select characters / whole lines |
| `y` / `d` / `p` | Copy / delete / paste |
| `yy` / `dd` | Copy / delete current line |
| `u` / `Ctrl-r` | Undo / redo |
| `.` | Repeat last edit |
| `gcc` | Toggle comment on the current line |
| Select lines, then `gc` | Toggle comments on the selection |
| `za` | Toggle current fold |
| `zR` / `zM` | Open / close all folds |

## Windows, files, and terminal buffers

| Shortcut or command | Action |
|---|---|
| `Ctrl-w`, then `h/j/k/l` | Move between windows |
| `Ctrl-w`, then `=` | Equalize window sizes |
| `:split` / `:vsplit` | Create horizontal / vertical split |
| `:w` | Save current file |
| `:wa` | Save all modified files |
| `:q` | Close current window |
| `:wq` | Save and close |
| `:qa` | Quit all windows; warns about unsaved changes |
| `:terminal` | Open a terminal buffer |
| `Ctrl-\`, then `Ctrl-n` | Leave terminal input mode |
| `i` in a terminal buffer | Resume terminal input |

## Useful commands

| Command | Action |
|---|---|
| `:DebugApi` | Launch the API using its existing VS Code configuration |
| `:Roslyn target` | Select the C# solution; open a C# file first |
| `:Lint` | Run configured Terraform/CloudFormation linting |
| `:CfnLint` | Explicitly lint the current CloudFormation template |
| `:ConformInfo` | Inspect formatter selection and availability |
| `:copen` | Open quickfix list |
| `:cnext` / `:cprevious` | Next / previous quickfix entry |
| `:Git` | Open Fugitive Git status |
| `:Gitsigns preview_hunk` | Preview the current change |
| `:Gitsigns stage_hunk` | Stage the current change |
| `:Mason` | Manage language servers and external tools |
| `:Lazy` | Inspect/manage plugins |
| `:checkhealth vim.lsp` | Check language-server configuration |
| `:messages` | Review recent errors and messages |
| `:verbose nmap <Space>tf` | Inspect a shortcut and where it was defined |

## Debugging and testing workflows

- **API:** build it first, open Neovim from `advisors-api`, then use `:DebugApi`.
- **Web:** keep `yarn startDev` running, press `F5`, select the browser configuration, and enter `http://localhost:3000`.
- Use the browser window launched by the debugger for browser breakpoints.
- Debugger panels may remain visible after termination.

Check active debug sessions:

```vim
:lua print(vim.tbl_count(require('dap').sessions()))
```

`0` means no active sessions. To terminate all sessions:

```vim
:lua require('dap').terminate({ all = true, hierarchy = true })
```

Close debugger panels:

```vim
:lua require('dapui').close()
```

Show concise output for the test under your cursor:

```vim
:lua require('neotest').output.open({ short = true, enter = true })
```

Toggle the accumulated test-output panel:

```vim
:lua require('neotest').output_panel.toggle()
```

The configured Neotest adapter handles **C# tests**. Run web tests through the appropriate `yarn nx test PROJECT_NAME` command, replacing `PROJECT_NAME` with the actual Nx project name.
