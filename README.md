# Neovim-Konfiguration (LazyVim)

Persönliche Neovim-IDE auf Basis von [LazyVim](https://lazyvim.org).
Die Konfiguration wird in diesem Git-Repository verwaltet. Das separate
[Dotfiles-Repository](https://github.com/hmars-t/dotfiles) richtet sie mit chezmoi
ein; es verwaltet die Neovim-Dateien nicht zusätzlich.

## Schnellstart: Neovim bedienen

Nach der Installation `nvim` starten und die Erstinstallation der Plugins und
Sprachwerkzeuge abwarten. Befehle mit `:` werden im Normalmodus eingegeben und
mit Enter bestätigt. `Esc` führt aus dem Einfügemodus zurück in den Normalmodus;
`i` beginnt das Einfügen. `<leader>` ist die Leertaste: `<leader>ff` bedeutet
also Leertaste, dann `f`, dann `f`. Alternativ funktioniert `;` als Präfix für dieselben
Kürzel, etwa `;ff` zur Dateisuche. Dadurch ersetzt `;` im Normal-, visuellen und
Operator-pending-Modus seine bisherige Funktion zum Wiederholen der Zeichensuche.

Für den schrittweisen Umstieg von VS Code: [Spickzettel und Übungen](UMSTIEG.md).
Mehrteilige Tastenkürzel erlauben eine Pause von bis zu 800 ms zwischen Tasten.

| Aktion | Eingabe |
|---|---|
| Datei speichern / Fenster schließen | `Strg+s` / `:q` (alle Fenster: `:qa`) |
| Alle Tastenkürzel nachschlagen | `<leader>` drücken und die Which-Key-Anzeige ansehen |
| Zwischen Fenstern wechseln | `Strg+h/j/k/l` (links/unten/oben/rechts; ggf. tmux-Pane) |
| Zwischen Buffern wechseln / Buffer schließen | `Shift+h/l` / `<leader>bd` |
| Suche aufheben / in Zwischenablage kopieren | `Esc` / `<leader>y` |
| LSP-Definition / Referenzen / Umbenennen | `gd` / `gr` / `<leader>cr` (bei aktivem LSP) |
| Diagnose anzeigen / nächste Diagnose | `<leader>cd` / `]d` |
| KI-Chat / Inline-Prompt | `<leader>ac` / `<leader>ai` (nur mit `opencode` im PATH) |

`Strg+R` für die Shell-History und `Strg+T` für die Dateisuche sind **fzf-Befehle
des Terminals**, keine Neovim-Tastenkürzel. Dafür ist `fzf` separat nötig.

### Die wichtigsten Neovim-Befehle

| Befehl | Zweck |
|---|---|
| `:Lazy` | Installierte/konfigurierte Plugins und ihren Status anzeigen |
| `:Lazy restore` | Plugin-Versionen aus `lazy-lock.json` wiederherstellen (z. B. nach einem Pull) |
| `:Lazy update` | Plugins bewusst aktualisieren; danach Lockfile prüfen und committen |
| `:LazyExtras` | Zusätzliche LazyVim-Funktionspakete auswählen |
| `:Mason` | Externe Sprachwerkzeuge wie LSP-Server, Formatter und Debugger anzeigen |
| `:checkhealth vim.lsp` | LSP-Status und mögliche Probleme prüfen |
| `<leader>rs` | LSP neu starten (`:lsp restart` ab Neovim 0.13, sonst `:LspRestart`) |
| `:Tutor` | Eingebauten interaktiven Neovim-Kurs starten |
| `:checkhealth` | Neovim und seine Abhängigkeiten auf Probleme prüfen |
| `:colorscheme everforest` | Aktives Farbschema bei Bedarf erneut setzen |

### Wie die Teile zusammenspielen

1. `bootstrap.sh` prüft/installiert **Systemvoraussetzungen** (Neovim, Node,
   Compiler, `fd`, `rg` usw.); mit `--check` prüft es nur. Es installiert weder
   Plugins noch Powerlevel10k oder `fzf`.
2. `init.lua` startet `lua/config/lazy.lua`. **lazy.nvim** installiert und lädt
   Neovim-Plugins, **LazyVim** liefert deren Standardkonfiguration. Eigene
   Anpassungen stehen in `lua/plugins/` und `lua/config/`.
3. Ein Plugin kann installiert sein, aber erst bei einem Befehl oder passenden
   Dateityp **geladen** werden. `lazy-lock.json` hält Plugin-Versionen fest;
   Plugins selbst liegen lokal unter `~/.local/share/nvim/lazy/`.
4. **Mason** installiert externe Programme für Neovim, z. B. Pyright oder
   Formatter, unter `~/.local/share/nvim/mason/`. Mason ist weder der
   Plugin-Manager noch ein Ersatz für die Build-Systeme CMake oder Meson.

Falls Everforest nicht zu sehen ist, mit `:lua print(vim.fn.stdpath("config"),
vim.g.colors_name)` prüfen, welche Konfiguration und welches Farbschema Neovim
tatsächlich geladen hat.

## Setup auf einer neuen Maschine

```bash
nvim_config="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$(dirname "$nvim_config")"
git clone https://github.com/hmars-t/nvim-config.git "$nvim_config"
bash "$nvim_config/bootstrap.sh"
nvim
```

Der Zielordner muss dafür noch frei sein. Eine vorhandene Konfiguration zuerst
sichern oder, falls sie bereits dieses Repository ist, wie unten synchronisieren.

Plugins und Sprachwerkzeuge werden beim ersten Start bzw. beim Öffnen einer
entsprechenden Datei installiert. Danach `:checkhealth` ausführen.

Voraussetzungen lassen sich jederzeit ohne Installation prüfen:

```bash
bash "${XDG_CONFIG_HOME:-$HOME/.config}/nvim/bootstrap.sh" --check
```

Benötigt werden Neovim >= 0.11.2 mit LuaJIT, Node.js >= 22 mit npm (u. a. für
Markdown-Werkzeuge), Python 3 mit venv/ensurepip, Git, curl, tar, unzip, ripgrep,
fd, lazygit, tmux sowie C-Compiler, make und cmake. Ruff wird von Mason installiert.
Das Bootstrap-Skript unterstützt
Homebrew (macOS/Linux) und apt (Debian/Ubuntu, auch in WSL).

Unter Debian/Ubuntu installiert es die Pakete aus den vorhandenen Paketquellen.
Liefern diese ein zu altes Neovim oder Node.js, bricht die abschließende Prüfung
mit einem Hinweis ab. In diesem Fall eine aktuelle
[Neovim-Version](https://github.com/neovim/neovim/blob/master/INSTALL.md) und
[Node.js-LTS-Version](https://nodejs.org/en/download) installieren und das Skript
erneut ausführen. Es werden keine zusätzlichen apt-Repositories eingerichtet.

## Setup auf macOS

```bash
# 1. Homebrew installieren (fragt auch nach den Xcode Command Line Tools):
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# 2. Command Line Tools müssen fertig installiert sein, dann:
brew install git chezmoi

# 3. Privates Dotfiles-Repo (GitHub-SSH-Zugang vorher einrichten),
#    nvim-Repo, Neovim und weitere Voraussetzungen:
chezmoi init --apply git@github.com:hmars-t/dotfiles.git
nvim
```

Nerd-Font: `brew install --cask font-firacode-nerd-font`, dann im Terminal-Programm
(iTerm2, Ghostty, …) als Schriftart einstellen — auf macOS gibt es keine zentrale
Monospace-Einstellung wie unter GNOME. Auf Linux bei Bedarf `wl-clipboard`
(Wayland) oder `xclip` (X11) für die Systemzwischenablage installieren.

Das Bootstrap-Skript erkennt Homebrew auch unter `/opt/homebrew` (Apple Silicon)
und `/usr/local` (Intel), wenn dessen Pfad in der nichtinteraktiven chezmoi-Shell
noch fehlt. Homebrew und die Xcode Command Line Tools müssen bereits eingerichtet
sein. macOS verwendet automatisch `pbcopy`/`pbpaste` für die Zwischenablage.
Für `Alt+j/k` muss das Terminal die Option-Taste als Alt/Meta senden.
OpenCode wird separat installiert und pro Maschine angemeldet; ohne OpenCode
bleibt die übrige Neovim-Einrichtung nutzbar.

## Struktur

| Pfad | Inhalt |
|---|---|
| `lua/config/options.lua` | Persönliche Optionen (u. a. 4-Spaces-Indent, relativenumber, scrolloff) |
| `lua/config/keymaps.lua` | Persönliche Keymaps inkl. tmux-Terminal-Integration |
| `lua/config/autocmds.lua` | Versionsabhängiger LSP-Neustart; übrige LSP-Keymaps kommen von LazyVim |
| `lua/config/tmux.lua` | Pane-Navigation und Projektterminals mit tmux |
| `lua/plugins/` | Eigene Plugin-Spezifikationen (z. B. everforest-Theme) |
| `lua/config/lazy.lua` | lazy.nvim-Setup + aktivierte LazyVim-Extras |

## Terminal-Workflow mit tmux

`tmux` startet eine neue Sitzung. Mit `tmux attach` lässt sich eine laufende
Sitzung fortsetzen. `tmux new-session -A -s projektname` öffnet eine benannte
Sitzung oder setzt sie fort. Der Start erfolgt bewusst manuell.

Die gemeinsame `~/.tmux.conf` verwendet `Ctrl-a` als Präfix:

| Taste | Aktion |
|---|---|
| `Ctrl-a c` | Neues Fenster im aktuellen Verzeichnis |
| `Ctrl-a \|` / `Ctrl-a -` | Pane rechts / darunter öffnen |
| `Ctrl-h/j/k/l` | Zwischen Neovim-Fenstern und tmux-Panes wechseln |
| `Ctrl-a h/j/k/l` | Direkt zwischen tmux-Panes wechseln |
| `Ctrl-a H/J/K/L` | Pane vergrößern |
| `Ctrl-a d` | Sitzung verlassen; Prozesse laufen weiter |
| `Ctrl-a s` | Sitzung auswählen |
| `Ctrl-a r` | tmux-Konfiguration neu laden |
| `Ctrl-a [` | Kopiermodus; `v` markiert, `y` kopiert |

In Neovim öffnen `<leader>mt` und `<leader>mv` einen tmux-Terminal-Pane
unterhalb bzw. rechts im aktuellen Neovim-Arbeitsverzeichnis. `<leader>` ist
die Leertaste. `<leader>va` markiert den gesamten Puffer; `Ctrl-a` wird von
tmux verwendet. Außerhalb von tmux bleiben die normalen Editor-Tasten aktiv.

Herdr ist für diesen Workflow nicht erforderlich. Bereits laufende
Herdr-Sitzungen lassen sich separat beenden, sobald ihre Prozesse fertig sind.

## Aktivierte LazyVim-Extras

- `lang.python` — Pyright, Ruff (LSP + Formatter), debugpy, neotest-pytest
- `dap.core` — Debugger-Basis (nvim-dap + DAP-UI)
- `test.core` — Test-Runner-Integration (neotest)
- `lang.yaml`, `lang.docker`, `lang.json`, `lang.markdown`

Weitere Extras lassen sich mit `:LazyExtras` aktivieren.

## Git-Sync zwischen Maschinen

Änderungen an Lua-Dateien und `lazy-lock.json` in diesem Repository committen
und pushen. Plugin-Updates bewusst mit `:Lazy update` durchführen, prüfen und
das geänderte Lockfile ebenfalls committen. Zugangsdaten gehören nicht ins Repo.

Auf anderen Maschinen:

```bash
git -C "${XDG_CONFIG_HOME:-$HOME/.config}/nvim" pull --ff-only
nvim
```

Anschließend `:Lazy restore` ausführen und nach Abschluss Neovim neu starten.
Das stellt die Plugin-Versionen aus `lazy-lock.json` wieder her. `:Lazy sync`
aktualisiert Plugins und ist daher kein Ersatz dafür.

Bei `chezmoi apply` wird ein fehlendes Neovim-Repository geklont und das
Bootstrap-Skript erneut geprüft. Bei erfüllten Voraussetzungen installiert es
nichts. Das anschließende automatische `git pull --ff-only` wird übersprungen,
wenn lokale Änderungen, ungepushte Commits oder kein Upstream vorliegen.
Netzwerk- und Git-Fehler werden angezeigt; andere Dotfiles werden weiter angewendet.
Auch nach einem automatischen Pull ist `:Lazy restore` nötig, wenn sich das
Lockfile geändert hat. `chezmoi diff` zeigt die Neovim-Dateien nicht an;
dafür `git -C "${XDG_CONFIG_HOME:-$HOME/.config}/nvim" diff` verwenden.

Die chezmoi-Skripte unterstützen `XDG_CONFIG_HOME`; optional kann
`NVIM_REPO_URL` beim Einrichten auf einen eigenen Fork zeigen. Bestehende
Konfigurationen ohne eigenes Git-Repository werden nicht überschrieben.

Die Reihenfolge beim Veröffentlichen von Änderungen an der Einrichtung ist:
erst dieses Repository einschließlich `bootstrap.sh` pushen, danach die
chezmoi-Skripte im Dotfiles-Repository.

## Unterschiede zwischen Maschinen

- **Gemeinsam versionieren:** Lua-Dateien, `lazyvim.json`, `lazy-lock.json` und
  das Bootstrap-Skript. Gleiche Neovim-Versionen reduzieren weitere Unterschiede.
- **Pro Maschine installieren:** Plugins, Mason-Werkzeuge und Treesitter-Parser.
  Daten-, Cache- und State-Verzeichnisse nicht zwischen Betriebssystemen kopieren.
  Das Lockfile fixiert Plugins, aber keine Neovim-, LSP- oder Formatter-Versionen.
- **tmux:** Die Integration aktiviert sich nur innerhalb von tmux; außerhalb
  funktioniert die normale Fensternavigation. Die tmux-Konfiguration verwaltet das Dotfiles-Repository mit chezmoi.
- **KI:** CodeCompanion wird nur aktiviert, wenn `opencode` im PATH liegt.
  Chat (`<leader>ac`) und Inline (`<leader>ai`) verwenden OpenCode über ACP.
  OpenCode separat installieren und pro Maschine anmelden; dessen Konfiguration
  allein ersetzt keine Authentifizierung. Nach der Installation Neovim neu starten.
- **Projekte:** Python-Umgebungen und Projektabhängigkeiten jeweils lokal anlegen.

## Notizen

- **Python-venvs:** Pyright findet externe Pakete (fastapi, sqlalchemy, ...) nur mit
  passendem Interpreter. Pro Komponente ein venv anlegen (`python -m venv .venv`) und
  per `pyrightconfig.json` (`venvPath`/`venv`) oder `:VenvSelect` auswählen.
- **Prüfung nach der Einrichtung:** `:checkhealth`, `:Mason` und eine Datei in den
  verwendeten Sprachen öffnen. KI und Zwischenablage separat prüfen.
