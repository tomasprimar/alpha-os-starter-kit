#!/bin/bash
# deploy — builds the two zips people download, one per language, in dist/.
# Nothing is uploaded: they are attached to a GitHub release by hand (see AGENTS.md).
cd "$(dirname "$0")/.." || exit 1
./scripts/verify.sh || { echo "verify est rouge : pas de zip."; exit 1; }
if [ -n "$(git status --porcelain kit)" ]; then
  echo "Le dossier kit/ contient des changements non enregistrés : enregistre-les d'abord."; exit 1
fi
mkdir -p dist && rm -f dist/alpha-os-starter-kit-*.zip
(cd kit && zip -qr -X ../dist/alpha-os-starter-kit-fr.zip mon-workspace -x '*.DS_Store') || exit 1
(cd kit && zip -qr -X ../dist/alpha-os-starter-kit-en.zip my-workspace -x '*.DS_Store') || exit 1
git rev-parse --short HEAD > dist/VERSION
echo "Zips prêts (version $(cat dist/VERSION)) :"
ls dist/*.zip
