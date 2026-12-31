#!/usr/bin/env bash
# flakes/mister-download-manager/update.sh
#
# Resolves the latest GitHub release, prefetches the per-arch SRI hashes,
# and rewrites the version + hashes inside this sub-flake's flake.nix.
#
# Usage:
#   ./update.sh [path/to/flake.nix]
#
# Then:
#   nix flake update --flake /dotfiles/nix
#   sudo nixos-rebuild switch --flake /dotfiles/nix

set -euo pipefail

REPO="anefzaoui/misterdownloadmanager"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FLAKE="${1:-$DIR/flake.nix}"

if [ ! -f "$FLAKE" ]; then
  echo "error: flake.nix not found at $FLAKE" >&2
  exit 1
fi

# --- current pin ---
current=$(grep -oE 'version\s*=\s*"[^"]+"' "$FLAKE" \
  | head -n1 | sed -E 's/.*"([^"]+)".*/\1/' || true)

if [ -z "$current" ]; then
  echo "error: could not find 'version = \"...\"' in $FLAKE" >&2
  exit 1
fi

# --- latest tag from GitHub (redirect, no API rate limit) ---
release_url=$(curl -fsSL --connect-timeout 10 --max-time 30 \
  -o /dev/null -w '%{url_effective}' \
  "https://github.com/${REPO}/releases/latest" 2>/dev/null || true)
tag="${release_url##*/}"

case "$tag" in
  v[0-9]*) ;;
  *) echo "error: could not resolve latest tag from GitHub" >&2; exit 1 ;;
esac

latest="${tag#v}"

if [ "$latest" = "$current" ]; then
  # echo "already on ${latest} — nothing to do"
  exit 0
fi

echo "bumping: ${current} -> ${latest}"
echo

prefetch_sri() {
  local url="$1" nix32
  nix32=$(nix-prefetch-url --type sha256 "$url")
  nix hash to-sri --type sha256 "$nix32"
}

base="https://github.com/${REPO}/releases/download/${tag}"

echo "prefetching x86_64 hash..."
h_x86=$(prefetch_sri "${base}/MisterDownloadManager-${latest}-linux-x86_64.tar.gz")

echo "prefetching aarch64 hash..."
h_arm=$(prefetch_sri "${base}/MisterDownloadManager-${latest}-linux-arm64.tar.gz")

echo
echo "  x86_64-linux  = \"${h_x86}\""
echo "  aarch64-linux = \"${h_arm}\""
echo

# --- rewrite flake.nix in place ---
NEW_VERSION="$latest" NEW_X86="$h_x86" NEW_ARM="$h_arm" \
  perl -pi -e '
    s/version\s*=\s*"[^"]+"/version = "$ENV{NEW_VERSION}"/;
    s/(x86_64-linux\s*=\s*)[^;]+;/${1}"$ENV{NEW_X86}";/;
    s/(aarch64-linux\s*=\s*)[^;]+;/${1}"$ENV{NEW_ARM}";/;
  ' "$FLAKE"

# --- sanity check ---
if ! grep -q "version = \"${latest}\"" "$FLAKE"; then
  echo "error: version substitution failed — inspect $FLAKE" >&2
  exit 1
fi

echo "updated $FLAKE to ${latest}"