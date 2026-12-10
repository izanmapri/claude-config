#!/bin/bash
# Añade el hook de sincronización diaria a ~/.claude/settings.json sin tocar el resto.
H="${HOME:-/root}"; F="$H/.claude/settings.json"
mkdir -p "$H/.claude"; [ -f "$F" ] || echo '{}' > "$F"
grep -q daily-sync.sh "$F" && exit 0
cp "$F" "$F.bak-antes-de-sync"
CMD="bash $H/.claude-config/daily-sync.sh" F="$F" node -e '
const fs=require("fs"),f=process.env.F,c=process.env.CMD;
const s=JSON.parse(fs.readFileSync(f,"utf8")||"{}");s.hooks=s.hooks||{};
for(const ev of ["UserPromptSubmit","SessionStart"]){(s.hooks[ev]=s.hooks[ev]||[]).push({hooks:[{type:"command",command:c}]});}
fs.writeFileSync(f,JSON.stringify(s,null,2)+"\n");'
