#!/usr/bin/env bash
# Installiert die System-Abhängigkeiten, die diese Neovim-Konfiguration erwartet.
# Getestet auf Ubuntu/Debian. Für andere Distributionen: Paketnamen entsprechend anpassen.

set -euo pipefail

have() { command -v "$1" >/dev/null 2>&1; }

echo "==> System-Pakete installieren ..."
if have apt-get; then
  sudo apt-get update -qq
  sudo apt-get install -y ripgrep fd-find unzip git curl build-essential cmake
  # Ubuntu liefert `fd` als `fdfind` — symlink für telescope & co.
  if ! have fd && have fdfind; then
    sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd
  fi
else
  echo "apt-get nicht gefunden – bitte ripgrep, fd-find, unzip, git, curl, build-essential, cmake manuell installieren."
fi

echo "==> lazygit installieren ..."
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
lazygit --version

echo "==> ruff installieren ..."
if ! have ruff; then
  curl -LsSf https://astral.sh/ruff/install.sh | sh
fi

echo ""
echo "Fertig. Weitere Hinweise:"
echo "  - LSP-Server (pyright, ...) installiert Neovim beim ersten Start automatisch via Mason."
echo "  - Für Python-Projekte pro Komponente ein venv anlegen (siehe README)."
