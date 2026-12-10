#!/usr/bin/env bash
# Publica exclusivamente ENCOFREITOR V1.1. No elimina releases ni ramas previas.
set -euo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO=OnRail76/ENCOFREITOR
TAG=v1.1
BRANCH=main
for cmd in git gh sha256sum python3; do command -v "$cmd" >/dev/null || { echo "Falta $cmd. Instálalo en tu entorno de Bazzite antes de continuar." >&2; exit 1; }; done
cd "$ROOT"
sha256sum -c SHA256SUMS.txt
# Use the existing GitHub CLI credentials, without modifying global git configuration.
gh auth status --hostname github.com
gh repo view "$REPO" >/dev/null
if gh release view "$TAG" --repo "$REPO" >/dev/null 2>&1; then
  echo "La release $TAG ya existe. No la sobrescribo." >&2; exit 1
fi
TMP="$(mktemp -d)"
trap 'rm -rf -- "$TMP"' EXIT
GIT=(git -c credential.helper= -c 'credential.helper=!gh auth git-credential')
"${GIT[@]}" clone --branch "$BRANCH" "https://github.com/$REPO.git" "$TMP/repo"
cd "$TMP/repo"
if git ls-remote --exit-code --tags origin "refs/tags/$TAG" >/dev/null 2>&1; then
  echo "La etiqueta $TAG ya existe. No la sobrescribo." >&2; exit 1
fi
# Preserve existing LICENSE and any unrelated repository files.
cmp -s LICENSE "$ROOT/LICENSE" || { echo "La licencia remota ha cambiado; revisa antes de publicar." >&2; exit 1; }
for item in game docs artwork archive; do mkdir -p "$item"; cp -a "$ROOT/$item/." "$item/"; done
for item in README.md RELEASE_NOTES.md VERSION PUBLICAR_GITHUB.sh SHA256SUMS.txt; do cp -a "$ROOT/$item" "$item"; done
git add game docs artwork archive README.md RELEASE_NOTES.md VERSION PUBLICAR_GITHUB.sh SHA256SUMS.txt
if ! git diff --cached --quiet; then
  if ! git var GIT_AUTHOR_IDENT >/dev/null 2>&1 || ! git var GIT_COMMITTER_IDENT >/dev/null 2>&1; then
    LOGIN="$(gh api user --jq .login)"
    UID_GH="$(gh api user --jq .id)"
    git config --local user.name "$LOGIN"
    git config --local user.email "${UID_GH}+${LOGIN}@users.noreply.github.com"
  fi
  git commit -m 'ENCOFREITOR V1.1 — Quad Arcade: juego, atlas, manual y archivo'
fi
"${GIT[@]}" push origin "$BRANCH"
SHA="$(git rev-parse HEAD)"
ASSETS="$TMP/assets"; mkdir "$ASSETS"
cp "$ROOT/game/ENCOFREITOR_V1.1/ENCOFREITOR_V1.1.tap" "$ASSETS/ENCOFREITOR_ZX_V1.1.tap"
cp "$ROOT"/docs/*.pdf "$ASSETS/"
cp "$ROOT/artwork/ENCOFREITOR_Mastertronic_Extrema.png" "$ASSETS/ENCOFREITOR_CARATULA.png"
python3 - "$ROOT" "$ASSETS" <<'PY'
import sys, zipfile
from pathlib import Path
root, out = map(Path, sys.argv[1:]); paths=[p for p in root.rglob('*') if p.is_file() and '.git' not in p.parts and '__pycache__' not in p.parts]
with zipfile.ZipFile(out/'ENCOFREITOR_ZX_V1.1_COMPLETO.zip','w',zipfile.ZIP_DEFLATED) as z:
    for p in paths: z.write(p, 'ENCOFREITOR_V1.1_PUBLICACION/'+p.relative_to(root).as_posix())
with zipfile.ZipFile(out/'ENCOFREITOR_ZX_V1.1_FUENTES.zip','w',zipfile.ZIP_DEFLATED) as z:
    for p in paths:
        if p.is_relative_to(root/'game'): z.write(p,p.relative_to(root/'game').as_posix())
PY
(cd "$ASSETS"; sha256sum *.tap *.zip *.pdf *.png > SHA256SUMS.txt)
gh release create "$TAG" --repo "$REPO" --target "$SHA" --title 'ENCOFREITOR V1.1 — QUAD ARCADE' --notes-file "$ROOT/RELEASE_NOTES.md" "$ASSETS"/*
gh release view "$TAG" --repo "$REPO" --json url,tagName,assets --jq '{url,tagName,assets:[.assets[].name]}'
echo 'Publicación terminada.'
