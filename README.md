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

### Push auf das interne GitLab

```bash
cd ~/.config/nvim
git remote add origin https://gitlab-extern.atb-potsdam.de/<user>/nvim-config.git
git push -u origin main
```

## Notizen

- **Python-venvs:** Pyright findet externe Pakete (fastapi, sqlalchemy, ...) nur mit
  passendem Interpreter. Pro Komponente ein venv anlegen (`python -m venv .venv`) und
  per `.pyrightconfig.json` (`venvPath`/`venv`) oder `:PyrightSetPython` setzen.
- **Rollback zur alten Konfiguration:** `~/.config/nvim.bak-20261210-153952` zurück
  nach `~/.config/nvim` verschieben.
