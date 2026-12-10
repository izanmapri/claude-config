#!/bin/bash
# Aplica la configuración del repo: preferencias, tema, skills propias y skills de skills.txt.
# Solo instala las líneas de skills.txt que aún no se han instalado en este contenedor.
C="$(cd "$(dirname "$0")" && pwd)"
export HOME=/root
mkdir -p /root/.claude/skills /root/.claude/.sync
cp "$C/preferencias.md" /root/.claude/CLAUDE.md
T=/root/.claude/skills/tema-chats
mkdir -p "$T/.claude-plugin" "$T/hooks"
cp "$C/theme/plugin.json" "$T/.claude-plugin/plugin.json"
cp "$C/theme/hooks.json" "$C/theme/register.ts" "$T/hooks/"
cp -r "$C/skills/." /root/.claude/skills/
done_list=/root/.claude/.sync/installed.txt
touch "$done_list"
grep -vE '^\s*(#|$)' "$C/skills.txt" | while read -r line; do
  grep -qxF "$line" "$done_list" && continue
  if npx -y skills add $line -g -y >/dev/null 2>&1 </dev/null; then echo "$line" >> "$done_list"; fi
done
if ! command -v agent-browser >/dev/null 2>&1; then npm install -g agent-browser >/dev/null 2>&1 || true; fi
grep -q AGENT_BROWSER_EXECUTABLE_PATH /root/.bashrc 2>/dev/null || echo 'export AGENT_BROWSER_EXECUTABLE_PATH=$(ls -d /opt/pw-browsers/chromium-*/chrome-linux*/chrome 2>/dev/null | head -1)' >> /root/.bashrc
if ! command -v codex >/dev/null 2>&1; then npm install -g @openai/codex >/dev/null 2>&1 || true; fi
if ! grep -q codex-plugin-cc /root/.claude/settings.json 2>/dev/null; then
  claude plugin marketplace add openai/codex-plugin-cc >/dev/null 2>&1 || true
  claude plugin install codex@openai-codex >/dev/null 2>&1 || true
fi
date +%F > /root/.claude/.sync/last-sync
