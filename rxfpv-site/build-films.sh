#!/usr/bin/env bash
set -euo pipefail
mkdir -p film-output
for item in *; do
  case "$item" in
    fragments|film-output|build-films.sh|films.sha256|vercel.json|node_modules) continue ;;
  esac
  cp -R "$item" film-output/
done
while read -r hash target; do
  cat fragments/"${target##*/}".[0-9][0-9] > "film-output/$target"
done < films.sha256
(cd film-output && sha256sum -c ../films.sha256)
