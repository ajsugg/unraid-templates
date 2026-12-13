#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work"/{scripts,templates,dest,bin}
cp scripts/index.sh "$work/scripts/"
sed 's|^dest=.*|dest="$work/dest"|' scripts/sync-templates.sh > "$work/scripts/sync.sh"
cp templates/* "$work/templates/"
cd "$work"
export work PATH="$work/bin:$PATH"
cat > bin/curl <<'EOF'
#!/bin/bash
set -eu
while [[ $1 != https:* ]]; do shift; done
cp "$work/templates/${1##*/}" "$3"
EOF
chmod +x bin/curl
cp templates/manifest.txt expected
bash scripts/index.sh
cmp expected templates/manifest.txt
bash scripts/sync.sh
echo '<Container><Name>Demo</Name><Repository>example/demo</Repository></Container>' > templates/test-fixture.xml
bash scripts/index.sh
bash scripts/sync.sh
cmp templates/test-fixture.xml dest/test-fixture.xml
bash scripts/sync.sh | grep '0 updated'
cp dest/test-fixture.xml original
echo '<broken>' > templates/test-fixture.xml
if bash scripts/sync.sh; then exit 1; fi
bash scripts/index.sh
if bash scripts/sync.sh; then exit 1; fi
rm templates/test-fixture.xml
if bash scripts/sync.sh; then exit 1; fi
cmp original dest/test-fixture.xml
echo 'Sync tests passed'
