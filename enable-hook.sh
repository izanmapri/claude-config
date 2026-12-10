#!/bin/bash
# Añade el hook de sincronización diaria a ~/.claude/settings.json (sin tocar el resto).
F=/root/.claude/settings.json
[ -f "$F" ] || echo '{}' > "$F"
grep -q daily-sync.sh "$F" && exit 0
CMD='bash /root/.claude-config/daily-sync.sh'
tmp=$(mktemp)
jq --arg c "$CMD" '.hooks.UserPromptSubmit += [{"hooks":[{"type":"command","command":$c}]}]
  | .hooks.SessionStart += [{"hooks":[{"type":"command","command":$c}]}]' "$F" > "$tmp" && mv "$tmp" "$F"
