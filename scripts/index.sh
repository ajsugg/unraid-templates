#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../templates"
export LC_ALL=C
shopt -s nullglob
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
echo '# Sugg catalog v1' > "$tmp"
for file in *.xml; do
  [[ $file =~ ^[a-z0-9][a-z0-9_-]*\.xml$ ]] || { echo "Invalid filename $file" >&2; exit 1; }
  if command -v sha256sum >/dev/null; then
    sha256sum "$file"
  else
    shasum -a 256 "$file"
  fi >> "$tmp"
done
cat "$tmp" > manifest.txt
