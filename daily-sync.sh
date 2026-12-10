#!/bin/bash
# Lo llama un hook de Claude Code en cada mensaje. Una vez al día descarga la última
# versión de este repo y aplica install.sh en segundo plano. Nunca bloquea el chat.
H="${HOME:-/root}"; S="$H/.claude/.sync"
mkdir -p "$S"
[ "$(cat "$S/last-try" 2>/dev/null)" = "$(date +%F)" ] && exit 0
date +%F > "$S/last-try"
(
  D="$H/.claude-config"
  if [ -d "$D/.git" ]; then git -C "$D" pull -q --ff-only; else git clone -q --depth 1 https://github.com/izanmapri/claude-config "$D"; fi
  bash "$D/install.sh"
) >"$S/log.txt" 2>&1 </dev/null &
disown
exit 0
