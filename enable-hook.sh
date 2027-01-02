#!/bin/bash
# Añade los hooks (sincronización diaria y recordatorio de skills) a ~/.claude/settings.json sin tocar el resto.
H="${HOME:-/root}"; F="$H/.claude/settings.json"
mkdir -p "$H/.claude"; [ -f "$F" ] || echo '{}' > "$F"
cp "$F" "$F.bak-antes-de-sync" 2>/dev/null
add(){ grep -q "$1" "$F" && return 0
CMD="bash $H/.claude-config/$1" EVS="$2" F="$F" node -e '
const fs=require("fs"),f=process.env.F,c=process.env.CMD;
const s=JSON.parse(fs.readFileSync(f,"utf8")||"{}");s.hooks=s.hooks||{};
for(const ev of process.env.EVS.split(",")){(s.hooks[ev]=s.hooks[ev]||[]).push({hooks:[{type:"command",command:c}]});}
fs.writeFileSync(f,JSON.stringify(s,null,2)+"\n");'
}
add daily-sync.sh UserPromptSubmit,SessionStart
add recordar-skills.sh UserPromptSubmit
