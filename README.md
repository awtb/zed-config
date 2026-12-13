# Zed config

[![License: MIT](https://img.shields.io/badge/license-MIT-c9ae75?style=flat-square&labelColor=202020)](LICENSE)
[![Zed config](https://img.shields.io/badge/Zed-config-62a0ea?style=flat-square&labelColor=202020&logo=zedindustries&logoColor=white)](https://zed.dev)
[![Vim mode](https://img.shields.io/badge/Vim-mode-8ff0a4?style=flat-square&labelColor=202020&logo=vim&logoColor=white)](#keymap)
[![Platform: macOS](https://img.shields.io/badge/platform-macOS-99c1f1?style=flat-square&labelColor=202020&logo=apple&logoColor=white)](#install)

My [Zed](https://zed.dev) settings, keymap and tasks, kept in git so they follow me between machines. Zed has no built-in settings sync, so the files live in this repository and are symlinked into Zed's config folder.

## Features

- **Vim mode** with `j k` to leave insert mode and `ctrl-h/j/k/l` to move between panes, docks and the terminal.
- **One shortcut per panel.** Every panel toggles with `cmd-shift-<letter>`; tool panels dock left, the agent docks right.
- **Python setup.** Pyrefly for types, Ruff for linting, formatting and import sorting on save.
- **Flat dark look.** Slate Dark with overrides that put one `#202020` background everywhere. The same look is packaged as the [State](https://github.com/awtb/state-theme) theme.
- **Extensions included.** The theme, icons and language extensions are listed in the settings, so Zed installs them by itself on a new machine.
- **Database task.** Opens the current project's Postgres database in [harlequin](https://harlequin.sh), reading the connection from the project's `.env`.

## Files

| File              | What it is                                                        |
| ----------------- | ----------------------------------------------------------------- |
| `settings.json`   | Editor, panel, agent, language and theme settings.                |
| `keymap.json`     | Custom key bindings on top of the default Zed keymap.             |
| `tasks.json`      | Global tasks, run with `task: spawn`.                             |
| `harlequin-db.sh` | Script behind the database tasks.                                 |
| `install.sh`      | Links the four files above into `~/.config/zed`.                  |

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

Clone the repository anywhere and run the install script:

```sh
git clone https://github.com/awtb/zed-config ~/Projects/pet/zed-config
~/Projects/pet/zed-config/install.sh
```

The script symlinks `settings.json`, `keymap.json`, `tasks.json` and `harlequin-db.sh` into `~/.config/zed`. A file that already exists there is kept as `<name>.bak`. It is safe to run again, and `ZED_CONFIG_DIR` overrides the target folder.

Do not move the clone afterwards without re-running the script: the links point at its absolute path.

### Requirements

- **Extensions.** Nothing to do: Zed installs the ones listed under `auto_install_extensions` in `settings.json` on startup. That covers the Slate theme, the File Icons icon theme and the language extensions (Dockerfile, Emmet, Git, HTML, INI, Just, Make, Nginx, Terraform, TOML).
- **Python tools.** `pyrefly` and `ruff` for the Python setup.
- **Database tasks.** `harlequin` with its Postgres adapter. The script also calls `~/.config/harlequin/install.sh`, which is not part of this repository; remove that line if you don't have it.

## How it works

```
~/.config/zed/settings.json  ->  ~/Projects/pet/zed-config/settings.json
~/.config/zed/keymap.json    ->  ~/Projects/pet/zed-config/keymap.json
~/.config/zed/tasks.json     ->  ~/Projects/pet/zed-config/tasks.json
~/.config/zed/harlequin-db.sh ->  ~/Projects/pet/zed-config/harlequin-db.sh
```

Zed reads and writes its config through the links, so edits made in Zed (`zed: open settings`, `zed: open keymap`) land in the repository. Everything else Zed keeps in `~/.config/zed` (conversations, prompts, local themes) stays out of git.

## Syncing

After changing the config:

```sh
cd ~/Projects/pet/zed-config && git commit -am "Update config" && git push
```

On another machine:

```sh
cd ~/Projects/pet/zed-config && git pull
```

## License

[MIT](LICENSE).
