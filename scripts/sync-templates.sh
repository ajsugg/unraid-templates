#!/bin/bash
set -euo pipefail
base=https://raw.githubusercontent.com/ajsugg/unraid-templates/main/templates
dest=/boot/config/plugins/community.applications/private/Sugg
[[ -d "$dest" && -w "$dest" ]] || { echo "Missing or unwritable directory $dest" >&2; exit 1; }
tmp=$(mktemp -d)
pending=
trap 'rm -rf "$tmp"; if [[ -n "$pending" ]]; then rm -f "$pending"; fi' EXIT
download() {
  curl -fsSL --proto '=https' --max-time 60 --retry 2 "$base/$1" -o "$tmp/$1"
}
download manifest.txt
{
  read -r header
  [[ $header == '# Sugg catalog v1' ]] || { echo 'Invalid catalog' >&2; exit 1; }
  while read -r hash file extra || [[ -n "$hash$file$extra" ]]; do
    [[ $hash =~ ^[a-f0-9]{64}$ && $file =~ ^[a-z0-9][a-z0-9_-]*\.xml$ && -z $extra && ! -e "$tmp/$file" ]] || { echo 'Invalid manifest entry' >&2; exit 1; }
    download "$file"
    (cd "$tmp" && echo "$hash  $file" | sha256sum -c -)
    php -r '
      $s=file_get_contents($argv[1]);
      if (stripos($s,"<!DOCTYPE")!==false) exit(1);
      $x=simplexml_load_string($s,"SimpleXMLElement",LIBXML_NONET);
      if ($x===false || $x->getName()!=="Container" || !strlen(trim((string)$x->Name)) || !strlen(trim((string)$x->Repository))) exit(1);
    ' "$tmp/$file" || { echo "XML validation failed for $file" >&2; exit 1; }
  done
} < "$tmp/manifest.txt"
shopt -s nullglob
count=0
changed=0
for path in "$tmp"/*.xml; do
  count=$((count+1))
  target="$dest/${path##*/}"
  if cmp -s "$path" "$target"; then continue; fi
  pending=$(mktemp "$dest/.pending.XXXXXX")
  cp "$path" "$pending"
  mv -f "$pending" "$target"
  pending=
  changed=$((changed+1))
done
echo "Sugg catalog: $count templates checked, $changed updated."
