#!/usr/bin/env bash
# Installiert die System-Abhängigkeiten, die diese Neovim-Konfiguration erwartet.
# Unterstützt: macOS (Homebrew) und Ubuntu/Debian (apt).
# Für andere Systeme: Paketnamen entsprechend anpassen.

set -euo pipefail

have() { command -v "$1" >/dev/null 2>&1; }

echo "==> System-Tools installieren ..."

if have brew; then
  # --- macOS (Homebrew) ---
  if ! xcode-select -p >/dev/null 2>&1; then
    echo "Hinweis: Fuer Treesitter-Parser wird der C-Compiler der Xcode Command Line Tools benoetigt:"
    echo "  xcode-select --install"
  fi
  brew install ripgrep fd lazygit ruff
elif have apt-get; then
  # --- Ubuntu/Debian ---
  sudo apt-get update -qq
  sudo apt-get install -y ripgrep fd-find unzip git curl build-essential cmake
  # Ubuntu liefert `fd` als `fdfind` — symlink für telescope & co.
  if ! have fd && have fdfind; then
    sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd
  fi

  # lazygit gibt es nicht in apt — via GitHub-Release (Linux-Binaries) installieren.
  if ! have lazygit; then
    ARCH=$(uname -m)
    case "$ARCH" in
      x86_64) LAZYARCH="x86_64" ;;
      aarch64) LAZYARCH="arm64" ;;
      *) echo "Unbekannte Architektur: $ARCH"; exit 1 ;;
    esac
    VERSION=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest | grep -oP '"tag_name":\s*"\K[^"]+' | sed 's/^v//')
    curl -fsSL "https://github.com/jesseduffield/lazygit/releases/download/v${VERSION}/lazygit_${VERSION}_Linux_${LAZYARCH}.tar.gz" \
      | sudo tar xz -C /usr/local/bin lazygit
  fi

  # ruff via offiziellem Installer (kein apt-Paket).
  if ! have ruff; then
    curl -LsSf https://astral.sh/ruff/install.sh | sh
  fi
else
  echo "Weder Homebrew (macOS) noch apt-get (Debian) gefunden."
  echo "Bitte manuell installieren: ripgrep, fd, lazygit, ruff, einen C-Compiler, unzip, cmake."
fi

echo ""
echo "Fertig. Weitere Hinweise:"
echo "  - LSP-Server (pyright, ...) installiert Neovim beim ersten Start automatisch via Mason."
echo "  - Für Python-Projekte pro Komponente ein venv anlegen (siehe README)."
