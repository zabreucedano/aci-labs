#!/usr/bin/env bash
# One-time setup: installs Hugo and downloads the PaperMod theme.
set -e
HUGO_VERSION=0.170.1
if ! command -v hugo >/dev/null || ! hugo version | grep -q "$HUGO_VERSION"; then
  wget -q -O /tmp/hugo.deb "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.deb"
  sudo dpkg -i /tmp/hugo.deb
fi
if [ ! -f themes/PaperMod/theme.toml ]; then
  git submodule add --depth=1 https://github.com/adityatelange/hugo-PaperMod.git themes/PaperMod 2>/dev/null \
    || git submodule update --init --recursive
fi
hugo version
echo "Setup done. Run: bash preview.sh"
