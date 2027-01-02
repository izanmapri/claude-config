#!/bin/bash
# Aplica la configuración del repo: preferencias, tema, skills propias y skills de skills.txt.
# Funciona en la nube (Linux) y en Mac. Solo instala lo que aún falta en esta máquina.
C="$(cd "$(dirname "$0")" && pwd)"
H="${HOME:-/root}"
mkdir -p "$H/.claude/skills" "$H/.claude/.sync"
if [ -f "$H/.claude/CLAUDE.md" ] && [ ! -f "$H/.claude/.sync/CLAUDE.md.original" ] \
   && ! cmp -s "$C/preferencias.md" "$H/.claude/CLAUDE.md"; then
  cp "$H/.claude/CLAUDE.md" "$H/.claude/.sync/CLAUDE.md.original"
fi
cp "$C/preferencias.md" "$H/.claude/CLAUDE.md"
T="$H/.claude/skills/tema-chats"
mkdir -p "$T/.claude-plugin" "$T/hooks"
cp "$C/theme/plugin.json" "$T/.claude-plugin/plugin.json"
cp "$C/theme/hooks.json" "$C/theme/register.ts" "$T/hooks/"
cp -R "$C/skills/." "$H/.claude/skills/"
done_list="$H/.claude/.sync/installed.txt"
touch "$done_list"
grep -vE '^[[:space:]]*(#|$)' "$C/skills.txt" | while read -r line; do
  grep -qxF "$line" "$done_list" && continue
  if npx -y skills add $line -g -y >/dev/null 2>&1 </dev/null; then echo "$line" >> "$done_list"; fi
done
if ! command -v agent-browser >/dev/null 2>&1; then npm install -g agent-browser >/dev/null 2>&1 || true; fi
if [ -d /opt/pw-browsers ]; then
  grep -q AGENT_BROWSER_EXECUTABLE_PATH "$H/.bashrc" 2>/dev/null || echo 'export AGENT_BROWSER_EXECUTABLE_PATH=$(ls -d /opt/pw-browsers/chromium-*/chrome-linux*/chrome 2>/dev/null | head -1)' >> "$H/.bashrc"
elif [ ! -f "$H/.claude/.sync/agent-browser-chrome" ] && command -v agent-browser >/dev/null 2>&1; then
  agent-browser install >/dev/null 2>&1 && touch "$H/.claude/.sync/agent-browser-chrome"
fi
if ! command -v codex >/dev/null 2>&1; then npm install -g @openai/codex >/dev/null 2>&1 || true; fi
if ! grep -q codex-plugin-cc "$H/.claude/settings.json" 2>/dev/null; then
  claude plugin marketplace add openai/codex-plugin-cc >/dev/null 2>&1 || true
  claude plugin install codex@openai-codex >/dev/null 2>&1 || true
fi
date +%F > "$H/.claude/.sync/last-sync"

# Hooks (sincronización y recordatorio de skills); idempotente.
bash "$C/enable-hook.sh" || true
