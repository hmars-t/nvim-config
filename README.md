# Neovim-Konfiguration (LazyVim)

Persönliche Neovim-IDE auf Basis von [LazyVim](https://lazyvim.org).
Migriert von der bisherigen Eigenbau-Konfiguration (Backup: siehe unten).

## Setup auf einer neuen Maschine

```bash
git clone <repo-url> ~/.config/nvim
~/.config/nvim/bootstrap.sh   # System-Tools (ripgrep, fd, lazygit, ruff, ...)
nvim                          # Plugins & LSP-Server installieren sich beim ersten Start automatisch
```

Danach `:checkhealth` ausführen, um fehlende Abhängigkeiten zu sehen.

## Setup auf macOS

```bash
# 1. Homebrew installieren (fragt auch nach den Xcode Command Line Tools):
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Neovim + chezmoi:
brew install neovim chezmoi

# 3. Dotfiles + nvim-Repo + System-Tools in einem Rutsch:
chezmoi init --apply hmars-t/dotfiles
```

Nerd-Font: `brew install --cask font-firacode-nerd-font`, dann im Terminal-Programm
(iTerm2, Ghostty, …) als Schriftart einstellen — auf macOS gibt es keine zentrale
Monospace-Einstellung wie unter GNOME.

## Struktur

| Pfad | Inhalt |
|---|---|
| `lua/config/options.lua` | Persönliche Optionen (u. a. 4-Spaces-Indent, relativenumber, scrolloff) |
| `lua/config/keymaps.lua` | Persönliche Keymaps inkl. Herdr-Terminal-Integration |
| `lua/config/autocmds.lua` | LSP-Keymaps (Muscle Memory aus der alten Config) |
| `lua/config/herdr.lua` | Integration des Herdr-Terminal-Multiplexers (portiert) |
| `lua/plugins/` | Eigene Plugin-Spezifikationen (z. B. everforest-Theme) |
| `lua/config/lazy.lua` | lazy.nvim-Setup + aktivierte LazyVim-Extras |

## Aktivierte LazyVim-Extras

- `lang.python` — Pyright, Ruff (LSP + Formatter), debugpy, neotest-pytest
- `dap.core` — Debugger-Basis (nvim-dap + DAP-UI)
- `test.core` — Test-Runner-Integration (neotest)
- `lang.yaml`, `lang.docker`, `lang.json`, `lang.markdown`

Weitere Extras lassen sich mit `:LazyExtras` aktivieren.

## Git-Sync zwischen Maschinen

Config-Änderungen committen und pushen; auf anderen Maschinen `git -C ~/.config/nvim pull`.
Die `lazy-lock.json` wird committet — dadurch installiert lazy.nvim überall exakt
die gleichen Plugin-Versionen. Mason (LSP-Server) installiert beim ersten Start
pro Maschine automatisch nach.

### Remote anlegen und pushen

```bash
cd ~/.config/nvim
git remote add origin <repo-url-bei-deinem-git-host>
git push -u origin main
```

## Notizen

- **Python-venvs:** Pyright findet externe Pakete (fastapi, sqlalchemy, ...) nur mit
  passendem Interpreter. Pro Komponente ein venv anlegen (`python -m venv .venv`) und
  per `.pyrightconfig.json` (`venvPath`/`venv`) oder `:PyrightSetPython` setzen.
- **Rollback zur alten Konfiguration:** `~/.config/nvim.bak-20261210-153952` zurück
  nach `~/.config/nvim` verschieben.
