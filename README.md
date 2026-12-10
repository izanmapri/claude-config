# claude-config

Mis skills y preferencias de Claude Code en la nube.

- `skills.txt`: lista maestra de skills. Añade una línea y haz push.
- `preferencias.md`: se copia a `~/.claude/CLAUDE.md`.
- `theme/`: tema granate y naranja.
- `skills/`: skills propias (`ahorro-limite`).
- `install.sh`: aplica todo e instala solo lo que falta.
- `daily-sync.sh` + `enable-hook.sh`: con el primer mensaje de cada día, cada chat descarga
  este repo y se pone al día en segundo plano.

Activar en un chat que ya existe (una sola vez):

```bash
D=/root/.claude-config; git clone -q --depth 1 https://github.com/izanmapri/claude-config $D; bash $D/install.sh; bash $D/enable-hook.sh
```
