# .files

Personal configuration for **Omarchy (Arch Linux)** and **macOS**.

## Installation

```sh
git clone https://github.com/davidkariuki/dotfiles.git ~/Work/dotfiles
cd ~/Work/dotfiles
./install.sh
```

Or run individual steps:

```sh
./install.sh packages
./install.sh link
./install.sh configure
```

`./install.sh unlink` removes the symlinks again. Existing real files are
backed up to `*.bak` before linking.

## Machine-specific config

Shared files live in `home/`. Files that differ per machine live in
`machines/<hostname>/`, mirroring the same layout, and are linked over the
shared ones by `./install.sh link`:

```
machines/
  Omarchy-PC/.config/hypr/windows.lua
  other-host/.config/hypr/...
```

The installer picks `$(hostname -s)`; set `OMARCHY_MACHINE=<name>` to override.
Pulling and re-running `link` is all a machine needs — no hand-editing.

## Git identity

`~/.gitconfig` ships no identity. Set it once per machine in the untracked
`~/.gitconfig.local`:

```ini
[user]
  name = Your Name
  email = you@example.com
```
