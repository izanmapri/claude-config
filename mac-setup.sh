#!/bin/bash
# Instala toda la configuración en un Mac (una sola vez). Después se actualiza sola cada día.
set -e
command -v git >/dev/null || { echo "Falta git: ejecuta 'xcode-select --install' y vuelve a intentarlo."; exit 1; }
command -v npx >/dev/null || { echo "Falta Node.js: instálalo desde https://nodejs.org (versión LTS) y vuelve a intentarlo."; exit 1; }
D="$HOME/.claude-config"
if [ -d "$D/.git" ]; then git -C "$D" pull -q --ff-only; else git clone -q --depth 1 https://github.com/izanmapri/claude-config "$D"; fi
echo "Instalando skills y preferencias (unos minutos)..."
bash "$D/install.sh"
bash "$D/enable-hook.sh"
echo "Listo. Abre una sesión nueva de Claude Code en el Mac para que lo cargue."
