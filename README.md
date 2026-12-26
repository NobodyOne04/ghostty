# ghostty

[Ghostty](https://ghostty.org) terminal config for macOS in the **archminimal** look: the same
palette as the Hyprland bar, launcher, login screen and nvim panels, one cyan accent
(`#00e5ff`), a translucent blurred background.

## Install

The config folder is a link to this repo, so `git pull` is the install. To set it up, clone the
repo to `~/projects/ghostty`:

```sh
git clone git@github.com:NobodyOne04/ghostty.git ~/projects/ghostty
```

Then link it. An existing `~/.config/ghostty` is moved aside to `.bak-…` first; if it's already
linked, or the repo isn't there, nothing happens:

```sh
[ -f ~/projects/ghostty/config ] && [ ! -L ~/.config/ghostty ] && mkdir -p ~/.config/ghostty && mv ~/.config/ghostty ~/.config/ghostty.bak-$(date +%Y%m%d-%H%M%S) && ln -sn ~/projects/ghostty ~/.config/ghostty
```

Reload with `cmd+shift+,`, also after each pull.

Undo: `rm ~/.config/ghostty` (only the link; no `-r`), then move the `.bak-…` folder back.

A config in `~/Library/Application Support/com.mitchellh.ghostty/config` is loaded too and
can override this one; keep it empty or remove it.

Shell integration and scrollback settings apply to new tabs and splits only: a tab open since
before the change keeps its old ones, even after `reload` in zsh.

`./status.sh` shows whether the installed config differs from this repo and whether another
file overrides it. It changes nothing.

## What's in it

- **Font**: JetBrains Mono 14 (Nerd Font symbols are built into Ghostty), ligatures off,
  slightly thicker strokes, 10% taller cells.
- **Colours**: background `#18191d` at 50% opacity with blur 30, foreground `#d0d2d0`,
  cyan cursor and selection, the archminimal 16-colour palette.
- **Window**: tabs in the title bar, balanced padding, state saved between launches, new
  tabs and splits open in the current folder.
- **Shell**: zsh integration with `ssh-env` / `ssh-terminfo` (remote hosts without
  `xterm-ghostty` work), block cursor, up to 100 MB of scrollback per
  tab or split. Commands and their arguments stay out of the title.
- **Input**: copy on select, left Option is Alt (for zsh, tmux and nvim Alt keys; the right
  Option still types symbols), a desktop notification when a command over 10 s
  finishes in a background window (not from inside tmux).
- **Closing**: a tab or split with a running job asks first.

## Keys

| Keys | Action |
|---|---|
| `ctrl+\`` (global) | drop-down quick terminal from anywhere |
| `cmd+t` / `cmd+d` / `cmd+shift+d` | new tab / split right / split down (built in) |
| `cmd+shift+enter` | zoom the split |
| `cmd+alt+h/j/k/l` | move between splits |
| `cmd+ctrl+h/j/k/l` | resize splits; `cmd+ctrl+=` equalize |
| `shift+enter` | sends `ESC CR` (newline in Claude Code and similar TUIs) |

Decisions: [docs/adr](docs/adr/README.md).
