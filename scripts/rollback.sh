#!/bin/bash
# rollback — rebuilds the two zips from an earlier saved version of the kit.
# Usage: ./scripts/rollback.sh [commit]   (default: the version before the current one)
cd "$(dirname "$0")/.." || exit 1
root=$PWD
ref="${1:-HEAD~1}"
git rev-parse --verify -q "$ref^{commit}" >/dev/null || { echo "Version inconnue : $ref"; exit 1; }
tmp=$(mktemp -d)
git archive "$ref" kit | tar -x -C "$tmp" || exit 1
mkdir -p dist && rm -f dist/alpha-os-starter-kit-*.zip
for pair in fr:mon-workspace en:my-workspace; do
  lang=${pair%%:*}; dir=${pair#*:}
  [ -d "$tmp/kit/$dir" ] || continue
  (cd "$tmp/kit" && zip -qr -X "$root/dist/alpha-os-starter-kit-$lang.zip" "$dir") || exit 1
done
git rev-parse --short "$ref" > dist/VERSION
rm -rf "$tmp"
echo "Zips reconstruits depuis la version $(cat dist/VERSION) :"
ls dist/*.zip
