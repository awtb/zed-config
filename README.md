# Zed config

[![License: MIT](https://img.shields.io/badge/license-MIT-c9ae75?style=flat-square&labelColor=202020)](LICENSE)
[![Zed config](https://img.shields.io/badge/Zed-config-62a0ea?style=flat-square&labelColor=202020&logo=zedindustries&logoColor=white)](https://zed.dev)
[![Vim mode](https://img.shields.io/badge/Vim-mode-8ff0a4?style=flat-square&labelColor=202020&logo=vim&logoColor=white)](#keymap)
[![Platform: macOS](https://img.shields.io/badge/platform-macOS-99c1f1?style=flat-square&labelColor=202020&logo=apple&logoColor=white)](#install)

My [Zed](https://zed.dev) settings, keymap and tasks, kept in git so they follow me between machines. Zed has no built-in settings sync, so the config folder itself is the repository.

## Features

- **Vim mode** with `j k` to leave insert mode and `ctrl-h/j/k/l` to move between panes, docks and the terminal.
- **One shortcut per panel.** Every panel toggles with `cmd-shift-<letter>`; tool panels dock left, the agent docks right.
- **Python setup.** Pyrefly for types, Ruff for linting, formatting and import sorting on save.
- **Flat dark look.** Slate Dark with overrides that put one `#202020` background everywhere. The same look is packaged as the [State](https://github.com/awtb/state-theme) theme.
- **Database task.** Opens the current project's Postgres database in [harlequin](https://harlequin.sh), reading the connection from the project's `.env`.

## Files

| File              | What it is                                                        |
| ----------------- | ----------------------------------------------------------------- |
| `settings.json`   | Editor, panel, agent, language and theme settings.                |
| `keymap.json`     | Custom key bindings on top of the default Zed keymap.             |
| `tasks.json`      | Global tasks, run with `task: spawn`.                             |
| `harlequin-db.sh` | Script behind the database tasks.                                 |
| `.gitignore`      | Ignores everything else Zed stores in this folder.                |

## Keymap

### Panels

| Keys          | Action                    |
| ------------- | ------------------------- |
| `cmd-shift-a` | Toggle agent panel        |
| `cmd-shift-e` | Toggle project panel      |
| `cmd-shift-g` | Toggle git panel          |
| `cmd-shift-d` | Toggle debug panel        |
| `cmd-shift-c` | Toggle collab panel       |
| `cmd-shift-b` | Toggle outline panel      |
| `cmd-shift-l` | Toggle workspace sidebar  |
| `cmd-escape`  | Focus the center pane     |

### Vim

| Keys                  | Mode   | Action                          |
| --------------------- | ------ | ------------------------------- |
| `j k`                 | Insert | Back to normal mode             |
| `space a`             | Normal | Toggle agent panel              |
| `shift-h` / `shift-l` | Normal | Previous / next tab             |
| `ctrl-h/j/k/l`        | Normal | Focus pane left/down/up/right   |

`shift-h` / `shift-l` and `ctrl-h/j/k/l` also work in the Markdown preview; `ctrl-h/j/k/l` also works in docks and the threads sidebar.

### Terminal, agent and Markdown preview

| Keys                 | Where            | Action                         |
| -------------------- | ---------------- | ------------------------------ |
| `ctrl-shift-h/j/k/l` | Terminal         | Focus pane left/down/up/right  |
| `alt-j` / `alt-k`    | Agent thread     | Scroll output down / up a line |
| `alt-l`              | Agent thread     | Scroll output to the bottom    |
| `j` / `k`            | Markdown preview | Scroll down / up               |
| `}` / `{`            | Markdown preview | Scroll down / up by item       |

## Tasks

| Task                                     | What it does                                   |
| ---------------------------------------- | ---------------------------------------------- |
| `DB: open Postgres (harlequin)`           | Opens the project's database in harlequin.     |
| `DB: open Postgres read-only (harlequin)` | Same, with harlequin's `--read-only` flag.     |

The script looks for a connection in this order: `$DATABASE_URL`, then the project's `.env` (`DATABASE_URL`, or the `DB_*` / `POSTGRES_*` / `PG*` variables), and otherwise prompts for a URL. Set `ENV_FILE` to read a file other than `.env`.

## Install

Clone into the Zed config folder before launching Zed for the first time, while the folder is still empty:

```sh
git clone https://github.com/awtb/zed-config ~/.config/zed
```

If Zed has already created the folder, move it aside first (`mv ~/.config/zed ~/.config/zed.bak`).

### Requirements

- **Extensions.** The Slate theme and the File Icons icon theme, installed from `zed: extensions`. The JetBrains themes and icons install automatically.
- **Python tools.** `pyrefly` and `ruff` for the Python setup.
- **Database tasks.** `harlequin` with its Postgres adapter. The script also calls `~/.config/harlequin/install.sh`, which is not part of this repository; remove that line if you don't have it.

## Syncing

After changing the config:

```sh
cd ~/.config/zed && git commit -am "Update config" && git push
```

On another machine:

```sh
cd ~/.config/zed && git pull
```

Zed reloads settings and key bindings as soon as the files change.

## License

[MIT](LICENSE).
