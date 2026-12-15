#!/usr/bin/env bash
# Prueft/installiert Voraussetzungen: Homebrew oder Debian/Ubuntu (apt).
# --check prueft nur, ohne Downloads oder Aenderungen am System.

set -euo pipefail

have() { command -v "$1" >/dev/null 2>&1; }

# chezmoi scripts can run before a macOS login shell has loaded Homebrew's PATH.
if ! have brew && [ "$(uname -s)" = Darwin ]; then
  for nvim_brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$nvim_brew" ]; then
      eval "$("$nvim_brew" shellenv)"
      break
    fi
  done
  unset nvim_brew
fi

nvim_supported() {
  local version
  version=$(nvim --version 2>/dev/null) || return 1
  [[ "$version" == *LuaJIT* ]] || return 1
  [[ "$version" =~ NVIM\ v([0-9]+)\.([0-9]+)\.([0-9]+) ]] || return 1
  (( BASH_REMATCH[1] > 0 || BASH_REMATCH[2] > 11 || (BASH_REMATCH[2] == 11 && BASH_REMATCH[3] >= 2) ))
}

node_supported() {
  local version
  version=$(node --version 2>/dev/null) || return 1
  [[ "$version" =~ ^v([0-9]+)\. ]] || return 1
  (( BASH_REMATCH[1] >= 22 ))
}

check_requirements() {
  local tool failed=0
  for tool in tmux git curl tar unzip rg fd lazygit node npm python3 cc make cmake; do
    if ! have "$tool"; then
      echo "Fehlendes Werkzeug: $tool" >&2
      failed=1
    fi
  done
  if ! nvim_supported; then
    echo "Neovim >= 0.11.2 mit LuaJIT fehlt oder ist nicht im PATH." >&2
    failed=1
  fi
  if ! node_supported; then
    echo "Node.js >= 22 wird fuer die Markdown-Werkzeuge benoetigt." >&2
    failed=1
  fi
  if ! python3 -c 'import venv, ensurepip' >/dev/null 2>&1; then
    echo "Python-Unterstuetzung fuer venv/ensurepip fehlt (Debian/Ubuntu: python3-venv)." >&2
    failed=1
  fi
  return "$failed"
}

case "${1:-}" in
  --check) check_requirements; exit $? ;;
  "") ;;
  *) echo "Aufruf: $0 [--check]" >&2; exit 2 ;;
esac

if check_requirements >/dev/null 2>&1; then
  echo "Neovim-Voraussetzungen sind bereits vorhanden."
  exit 0
fi

echo "==> Fehlende Neovim-Voraussetzungen installieren ..."

if have brew; then
  # Homebrew kann auch unter Linux verwendet werden.
  if [ "$(uname -s)" = Darwin ] && ! xcode-select -p >/dev/null 2>&1; then
    echo "Hinweis: Fuer Treesitter-Parser wird der C-Compiler der Xcode Command Line Tools benoetigt:"
    echo "  xcode-select --install"
    exit 1
  fi
  packages=()
  for pair in tmux:tmux git:git curl:curl unzip:unzip rg:ripgrep fd:fd lazygit:lazygit python3:python cmake:cmake; do
    have "${pair%%:*}" || packages+=("${pair#*:}")
  done
  if ! have nvim; then
    packages+=(neovim)
  elif ! nvim_supported; then
    if brew list --versions neovim >/dev/null 2>&1; then
      brew upgrade neovim
    else
      packages+=(neovim)
    fi
  fi
  if ! have node || ! have npm; then
    packages+=(node)
  elif ! node_supported; then
    if brew list --versions node >/dev/null 2>&1; then
      brew upgrade node
    else
      packages+=(node)
    fi
  fi
  if have python3 && ! python3 -c 'import venv, ensurepip' >/dev/null 2>&1; then
    packages+=(python)
  fi
  if [ "${#packages[@]}" -gt 0 ]; then
    brew install "${packages[@]}"
  fi
elif have apt-get; then
  # --- Ubuntu/Debian ---
  sudo apt-get update -qq
  sudo apt-get install -y tmux ripgrep fd-find unzip git curl build-essential cmake \
    neovim nodejs npm python3 python3-pip python3-venv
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
    VERSION=$(curl -fsSL https://api.github.com/repos/jesseduffield/lazygit/releases/latest \
      | python3 -c 'import json, sys; print(json.load(sys.stdin)["tag_name"].lstrip("v"))')
    curl -fsSL "https://github.com/jesseduffield/lazygit/releases/download/v${VERSION}/lazygit_${VERSION}_Linux_${LAZYARCH}.tar.gz" \
      | sudo tar xz -C /usr/local/bin lazygit
  fi

  # Ruff und weitere Sprachwerkzeuge installiert Mason innerhalb von Neovim.
else
  echo "Weder Homebrew (macOS) noch apt-get (Debian) gefunden."
  check_requirements || true
  exit 1
fi

if ! check_requirements; then
  echo "Die Paketquellen liefern eventuell zu alte Versionen. Bitte Neovim/Node.js aktualisieren (siehe README) und erneut ausfuehren." >&2
  exit 1
fi

echo ""
echo "Fertig. Weitere Hinweise:"
echo "  - LSP-Server (pyright, ...) installiert Neovim beim ersten Start automatisch via Mason."
echo "  - Für Python-Projekte pro Komponente ein venv anlegen (siehe README)."
