#!/usr/bin/env bash
set -u
for c in node npm java wine makensis gh; do
  if command -v "$c" >/dev/null; then echo "OK  $c $(command -v $c)"; else echo "FALTA  $c"; fi
done
echo "ANDROID_HOME=${ANDROID_HOME:-vacio}"
node --check electron/main.js && node --check electron/preload.js && echo "Electron JS OK"
