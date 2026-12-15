**Von VS Code zu Neovim: dein Spickzettel**

Diese Übersicht passt zur Konfiguration in diesem Repository auf Linux und
macOS. Voraussetzung ist Neovim >= 0.11.2; der LSP-Neustart unterstützt auch
die nativen Befehle ab Neovim 0.13. Die Basis ist LazyVim mit Snacks, Blink,
Python (Pyright/Ruff), Git, Tests, Debugging und CodeCompanion mit OpenCode.

Beginne mit wenigen Kürzeln und ergänze den Rest bei echten Aufgaben.
Die fünf Übungseinheiten am Ende geben dir eine mögliche Reihenfolge.

**Drei Begriffe und die Schreibweise**

- **Normalmodus:** Hier bewegen und bearbeiten die Tasten den Text. `Esc`
  bringt dich zurück. Im Zweifel zuerst `Esc` drücken.
- **Einfügemodus:** Hier tippst du Text wie in VS Code. `i` startet ihn.
- **Visueller Modus:** Hier markierst du Text mit `v` oder ganze Zeilen mit `V`.

Eine Datei liegt in einem **Buffer**. Ein **Fenster/Split** zeigt einen Buffer.
Mehrere Fenster können dieselbe Datei zeigen. Vim-Tabs sind Sammlungen von
Fenstern; für den Anfang wechselst du Dateien über Buffer.

`<leader>` ist bei dir die **Leertaste**. `<leader>ff` bedeutet nacheinander
Leertaste, `f`, `f`. Großschreibung zählt: `dO` endet mit einem großen `O`.
Dein alternatives Präfix `;` funktioniert ebenfalls. Für die Beispiele hier
verwenden wir die Leertaste. `Strg+s` bedeutet gleichzeitig drücken.
Befehle, die mit `:` beginnen, schließt du mit `Enter` ab.

**Zum Nachschlagen und wenn etwas unklar ist**

| Aufgabe | Eingabe |
|---|---|
| Verfügbare Kürzel entdecken | Im Normalmodus Leertaste drücken und kurz warten |
| Alle Tastenkürzel durchsuchen | `<leader>sk` |
| Befehle suchen, ähnlich einer Command Palette | `<leader>sC` |
| Hilfe zu einem Thema | `:help thema`, z. B. `:help text-objects` |
| Aktuelle Belegung prüfen | `:verbose nmap <Space>bd` |
| Plugins anzeigen | `:Lazy` |
| Sprachwerkzeuge anzeigen | `:Mason` |
| LSP-Zustand prüfen | `:checkhealth vim.lsp` |
| Formatierungszustand prüfen | `:LazyFormatInfo` und `:ConformInfo` |
| LSP neu starten | `<leader>rs` (passt den Befehl an die Neovim-Version an) |
| Eingebauten Lernkurs starten | `:Tutor` |

Plugin-Updates bewusst mit `:Lazy update` durchführen. `:Lazy restore`
stellt die Versionen aus deinem Lockfile wieder her. Zum Lernen sind keine
zusätzlichen Plugins erforderlich.

**Die wichtigsten Entsprechungen zu VS Code**

Alle Einträge gelten im Normalmodus, wenn kein anderer Modus genannt ist.
LSP-Aktionen benötigen einen aktiven Server für die betreffende Sprache.

| Was du aus VS Code kennst | Bei dir in Neovim |
|---|---|
| Projektordner öffnen | Im Terminal `cd /pfad/zum/projekt`, dann `nvim .` |
| Datei schnell öffnen (`Strg+p`) | `<leader><leader>` oder `<leader>ff` |
| Explorer ein-/ausblenden | `<leader>e` |
| Geöffnete Dateien auswählen | `<leader>,` |
| Zur vorherigen/nächsten Datei | `Shift+h` / `Shift+l` |
| Projektweit suchen | `<leader>/` |
| In aktueller Datei suchen | `/suchtext`, `Enter`; danach `n` / `N` |
| Projektweit suchen und ersetzen | `<leader>sr`; Treffer und Änderungen vor dem Anwenden prüfen |
| Speichern | `Strg+s` im Normal- oder Einfügemodus |
| Datei schließen und Splits erhalten | `<leader>bd` |
| Aktuelles Fenster schließen | `:q` |
| Alle Fenster schließen | `:qa` oder `<leader>qq` |
| Ungespeicherte Änderung der aktuellen Datei verwerfen und neu laden | `:e!` |
| Definition öffnen | `gd` |
| Vom Sprung zurück / wieder vorwärts | `Strg+o` / `Strg+i` |
| Referenzen suchen | `gr` |
| Implementierungen suchen | `gI` |
| Typdefinition suchen | `gy` |
| Dokumentation anzeigen | `K` |
| Symbol umbenennen | `<leader>cr` |
| Quick Fix / Code Action | `<leader>ca` |
| Vervollständigung im Einfügemodus öffnen | `Strg+Leertaste` |
| Vorschlag auswählen / übernehmen | Pfeiltasten oder `Strg+n/p`, dann `Enter`; `Strg+y` wählt und übernimmt einen Vorschlag |
| Symbolübersicht der Datei | `<leader>ss` |
| Fehlermeldung unter dem Cursor | `<leader>cd` |
| Nächste/vorherige Diagnose | `]d` / `[d` |
| Projektweite Problemliste | `<leader>xx` |
| Code formatieren | `<leader>cf` |
| Automatisches Formatieren beim Speichern umschalten | `<leader>uf` global; `<leader>uF` nur für diese Datei |
| Zeile aus-/einkommentieren | `gcc`; bei Auswahl `gc` |
| Zeile(n) verschieben | `Alt+j` / `Alt+k` |
| Git-Oberfläche öffnen | `<leader>gg` |
| Git-Änderung an der aktuellen Stelle ansehen | `<leader>ghp` |
| Terminal im Projekt öffnen | `<leader>ft` |

In Auswahlfenstern suchst du durch Tippen, bewegst dich mit den Pfeiltasten
und öffnest mit `Enter`. `Esc` wechselt je nach Fenster zunächst in den
Normalmodus; mit `q` oder erneutem `Esc` lässt sich der Picker schließen.
Die Explorer-Hilfe findest du mit `?` im Normalmodus.

**Text bearbeiten: wenige Bausteine reichen anfangs**

| Ziel | Tasten |
|---|---|
| Text vor/hinter dem Cursor einfügen | `i` / `a` |
| Am Zeilenende weiterschreiben | `A` |
| Neue Zeile darunter/darüber beginnen | `o` / `O` |
| Ein Wort vor / an den Anfang des vorigen Wortes | `w` / `b` |
| Zeilenanfang / erstes Zeichen / Zeilenende | `0` / `^` / `$` |
| Fünf Zeilen abwärts | `5j` |
| Dateianfang / Dateiende | `gg` / `G` |
| Zu Zeile 42 | `42G` oder `:42` |
| Rückgängig / wiederherstellen | `u` / `Strg+r` |
| Zeichen löschen | `x` |
| Zeile löschen / kopieren | `dd` / `yy` |
| Einfügen hinter/vor Cursor oder Zeile | `p` / `P` |
| Wortinhalt ersetzen | `ciw`, neuen Text schreiben, `Esc` |
| Inhalt innerhalb von Anführungszeichen ersetzen | `ci"`, neuen Text schreiben, `Esc` |
| Letzte Änderung wiederholen | `.` |
| Zeichenweise / zeilenweise markieren | `v` / `V` |
| Markierte Zeilen einrücken / ausrücken | `>` / `<` |
| Auswahl in Systemzwischenablage kopieren | Markieren, dann `<leader>y` |

Du synchronisierst bereits mit der Systemzwischenablage (`unnamedplus`),
und `wl-copy` wurde erkannt. Normales Löschen/Kopieren kann deshalb auch
die Systemzwischenablage ändern. Dein `<leader>p` ersetzt eine Auswahl,
ohne den bisherigen Registerinhalt durch den gelöschten Text zu ersetzen.

Die Bewegungen bilden zusammen mit Aktionen eine kleine Sprache:
`d` löscht, `c` ändert, `y` kopiert; `iw` bedeutet „inneres Wort“.
Deshalb sind `diw`, `ciw` und `yiw` dieselbe Auswahl mit verschiedenen Aktionen.
Pfeiltasten und Maus dürfen beim Einstieg weiter helfen.

**Fenster und Terminal**

| Ziel | Tasten |
|---|---|
| Zweites Fenster rechts / darunter | `<leader>\|` / `<leader>-` |
| Zwischen Fenstern wechseln | `Strg+h/j/k/l` |
| Fenster schließen | `<leader>wd` oder `:q` |
| In einem normalen Neovim-Terminal zurück in den Normalmodus | `Strg+\`, dann `Strg+n` |
| tmux-Terminal darunter / rechts | `<leader>mt` / `<leader>mv`, nur innerhalb von tmux |

tmux ist eine zusätzliche Ebene. Für die ersten Übungen reicht
`<leader>ft`. Wenn du tmux nutzt, ist dein Präfix `Strg+a`:
`Strg+a`, dann `d` löst die Sitzung, während Prozesse weiterlaufen.
`Strg+a`, dann `c` öffnet ein neues tmux-Fenster.

**Python, Tests und Debugger später dazunehmen**

| Ziel | Eingabe |
|---|---|
| Python-Umgebung auswählen | `<leader>cv` oder `:VenvSelect` |
| Test am Cursor ausführen | `<leader>tr` |
| Tests der aktuellen Datei ausführen | `<leader>tt` |
| Testübersicht öffnen | `<leader>ts` |
| Testausgabe anzeigen | `<leader>to` |
| Breakpoint setzen/entfernen | `<leader>db` |
| Debugging starten/fortsetzen | `<leader>dc` |
| Nächste Zeile, Aufruf überspringen | `<leader>dO` |
| In Aufruf hineinspringen / ihn verlassen | `<leader>di` / `<leader>do` |
| Debugger-Oberfläche ein-/ausblenden | `<leader>du` |
| Debugging beenden | `<leader>dt` |

pytest und die Projektabhängigkeiten müssen in der ausgewählten
Projektumgebung installiert sein. Mason liefert Sprachwerkzeuge wie Ruff
und debugpy; es installiert keine Bibliotheken deines Projekts.
VS-Code-Startkonfigurationen in `.vscode/launch.json` sind projektbezogen;
ihre Eignung für nvim-dap ist separat zu prüfen, sobald du sie brauchst.

**KI mit deiner aktuellen Einrichtung**

Dein Standard ist CodeCompanion mit **OpenCode**.

| Ziel | Eingabe |
|---|---|
| Chat ein-/ausblenden | `<leader>ac` |
| Aktionsauswahl | `<leader>aa` |
| Inline-Änderung anfordern | `<leader>ai`, auch bei markiertem Text |
| Im Chat eine Nachricht senden | `Esc`, dann `Enter`; alternativ `Strg+s` |
| Adapter und Modell wählen | Im Chat im Normalmodus `ga` |
| Verfügbare Chat-Tastenkürzel | Im Chat im Normalmodus `?` |
| Weitere ACP-Sitzungsoptionen | Im Chat `/acp_session_options` auswählen |

Beispiele für Nachrichten im Chat:

```text
Erkläre die Aufgabe dieser Datei: #{buffer}
Warum schlägt dieser Code fehl? #{selection} #{diagnostics}
Prüfe meine Änderungen auf Fehler: #{diff}
```

Für `#{selection}` zuerst im Code mit `v` oder `V` markieren, dann `Esc`
und den Chat öffnen. `#` bietet die Kontextauswahl; `/file` und `/buffer`
bieten die Auswahl von Dateien bzw. offenen Buffern.

Beachte den Modus und das Fenster: `Strg+s` speichert im Code die Datei,
sendet aber im KI-Chat deine Nachricht. Im KI-Chat kann `ga` andere Modelle
nur anbieten, wenn der jeweilige Agent sie bereitstellt und angemeldet ist.
Der separat auswählbare Codex-Agent benötigt `codex-acp`, das derzeit fehlt.
Bleibe zunächst beim vorhandenen OpenCode-Adapter.

**Fünf kleine Übungseinheiten**

Jede Einheit kann mehrere Tage dauern. Verwende für produktive Arbeit weiter
VS Code, wenn eine Aufgabe in Neovim gerade zu viel Aufmerksamkeit bindet.

1. **Eine kleine Datei ändern.** Projekt mit `nvim .` öffnen, Datei mit
   `<leader><leader>` finden, `i`, Text schreiben, `Esc`, `Strg+s`, `:q`.
   Ziel: sicher zwischen Schreiben und Befehlen wechseln.
2. **Bewegen und überarbeiten.** `/suchtext`, `n`, `w`, `b`, `ciw`, `u`
   und `.` ausprobieren. Ziel: kleine Änderungen ohne Menüsuche.
3. **Zwischen Dateien und Symbolen springen.** `<leader>,`, `Shift+h/l`,
   `<leader>/`, `gd`, `Strg+o`, `K`, `<leader>cr` und `<leader>ca`.
   Ziel: einen kleinen Bug über mehrere Dateien verfolgen.
4. **Deinen normalen Arbeitsablauf ausführen.** Projektumgebung mit
   `<leader>cv` wählen, Test mit `<leader>tr`, Git mit `<leader>gg`,
   Shell mit `<leader>ft`. Ziel: einen überschaubaren Fix fertigstellen.
5. **Debugger und KI ergänzen.** Breakpoint mit `<leader>db`, Start mit
   `<leader>dc`; danach eine kleine Codeauswahl im Chat erklären lassen.
   Ziel: nur die Funktionen hinzufügen, die du bei echten Aufgaben brauchst.

Die erste kleine Merkliste reicht: `Esc`, `i`, `Strg+s`, `u`, `/`, `n`,
`<leader><leader>`, `<leader>,`, `gd`, `Strg+o`, `K`, `:q`.

**Hinweise für macOS und die Synchronisierung**

- Die Einrichtung erfolgt über chezmoi; Neovim selbst liegt als separates
  Git-Repository unter `${XDG_CONFIG_HOME:-$HOME/.config}/nvim`.
- Homebrew und Xcode Command Line Tools zuerst einrichten. Das Bootstrap-Skript
  erkennt Homebrew auf Apple Silicon und Intel auch außerhalb des Shell-PATH.
- Die Systemzwischenablage verwendet auf macOS `pbcopy`/`pbpaste`.
- Für `Alt+j/k` muss dein Terminal Option als Alt/Meta senden.
  Falls macOS `Strg+Leertaste` abfängt, den Systemkurzbefehl zum Wechsel der
  Eingabequelle prüfen oder ein anderes Completion-Kürzel konfigurieren.
- Nach einem Konfigurationsupdate Neovim neu starten. Falls sich
  `lazy-lock.json` geändert hat, `:Lazy restore` ausführen und danach erneut
  starten. OpenCode auf jeder Maschine separat installieren und anmelden.

Die alten eigenen Kürzel `<leader>w`, `<leader>q`, `<leader>d`,
`<leader>nh`, `<leader>rn`, `gi` und `gt` wurden entfernt, damit LazyVims
Menüs und die normalen Vim-Bewegungen frei bleiben. Verwende stattdessen
`Strg+s`, `:q`, `<leader>cd`, `Esc`, `<leader>cr`, `gI` und `gy`.
