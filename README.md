# Zed config

[![License: MIT](https://img.shields.io/badge/license-MIT-c9ae75?style=flat-square&labelColor=202020)](LICENSE)
[![Zed config](https://img.shields.io/badge/Zed-config-62a0ea?style=flat-square&labelColor=202020&logo=zedindustries&logoColor=white)](https://zed.dev)
[![Vim mode](https://img.shields.io/badge/Vim-mode-8ff0a4?style=flat-square&labelColor=202020&logo=vim&logoColor=white)](#keymap)
[![Platform: macOS](https://img.shields.io/badge/platform-macOS-99c1f1?style=flat-square&labelColor=202020&logo=apple&logoColor=white)](#install)

My [Zed](https://zed.dev) settings, keymap, tasks and extension list in one repository. Zed has no built-in settings sync, so this is how the setup follows me between machines.

## Install

```sh
git clone https://github.com/awtb/zed-config
cd zed-config
./install.sh
```

Start Zed afterwards. It picks up the settings and installs the [extensions](#extensions) on its own.

`install.sh` symlinks the config files into `~/.config/zed`. A file that already exists there is kept as `<name>.bak`, and the script is safe to run again. Set `ZED_CONFIG_DIR` to link into a different folder.

## What's inside

| File              | What it is                                                         |
| ----------------- | ------------------------------------------------------------------ |
| `settings.json`   | Editor, panels, agent, Python, theme and the extension list.       |
| `keymap.json`     | Custom key bindings on top of the default Zed keymap.              |
| `tasks.json`      | Global tasks, run with `task: spawn`.                              |
| `harlequin-db.sh` | Script behind the database tasks.                                  |
| `install.sh`      | Links the four files above into `~/.config/zed`.                   |

## Settings

- **Editing.** Vim mode on the default Zed keymap, split diff view, 15 pt editor font and 16 pt UI font.
- **Layout.** Project, outline, git and collab panels dock left; the agent panel docks right.
- **Look.** Slate Dark with overrides that put one `#202020` background everywhere, faint borders and italic comments. The same look is packaged as the [State](https://github.com/awtb/state-theme) theme.
- **Python.** Pyrefly for types and Ruff for linting, with formatting and import sorting on save. Pyright, basedpyright, ty and pylsp are switched off.
- **Agent.** Claude Haiku 4.5 through Copilot Chat as the default model, plus the Claude and Codex agent servers. Agent tools are allowed to run without asking.

### Extensions

Zed installs everything listed under `auto_install_extensions` on startup, so nothing has to be installed by hand.

| Kind      | Extensions                                                                            |
| --------- | ------------------------------------------------------------------------------------- |
| Theme     | `slate` (in use), `jetbrains-themes`                                                  |
| Icons     | `file-icons` (in use), `jetbrains-new-ui-icons`                                       |
| Languages | `dockerfile`, `html`, `ini`, `just`, `make`, `nginx`, `terraform`, `toml`             |
| Tools     | `emmet`, `git-firefly`                                                                |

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

| Task                                      | What it does                                |
| ----------------------------------------- | ------------------------------------------- |
| `DB: open Postgres (harlequin)`           | Opens the project's database in harlequin.  |
| `DB: open Postgres read-only (harlequin)` | Same, with harlequin's `--read-only` flag.  |

The script looks for a connection in this order:

1. `$DATABASE_URL`
2. the project's `.env`: `DATABASE_URL`, or the `DB_*` / `POSTGRES_*` / `PG*` variables
3. a prompt for the URL

Set `ENV_FILE` to read a file other than `.env`.

## Syncing

The files in `~/.config/zed` are links into the clone:

```
~/.config/zed/settings.json    ->  <clone>/settings.json
~/.config/zed/keymap.json      ->  <clone>/keymap.json
~/.config/zed/tasks.json       ->  <clone>/tasks.json
~/.config/zed/harlequin-db.sh  ->  <clone>/harlequin-db.sh
```

Zed reads its config through the links, so the repository is always the live config. Everything else Zed keeps in `~/.config/zed` (conversations, prompts, local themes) stays out of git.

To publish a change, from the clone:

```sh
git commit -am "Update config" && git push
```

To pick it up on another machine:

```sh
git pull
```

The links point at the clone's absolute path. If you move the clone, run `./install.sh` again.

## Requirements

Only what the config calls out to; Zed itself needs nothing extra.

- **Python setup:** [`pyrefly`](https://pyrefly.org) and [`ruff`](https://docs.astral.sh/ruff/).
- **Database tasks:** [`harlequin`](https://harlequin.sh) with its Postgres adapter. The script also calls `~/.config/harlequin/install.sh`, which is not part of this repository; remove that line if you don't have it.

## License

[MIT](LICENSE).
