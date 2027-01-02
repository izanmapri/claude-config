#!/bin/bash
# Lo llama un hook en cada mensaje del usuario: recuerda a Claude usar las skills.
cat <<'TXT'
[Recordatorio del usuario] Antes de responder:
1. Mira los "Paquetes fijos por tipo de trabajo" de CLAUDE.md y decide qué tipo de tarea es.
2. Carga con la herramienta Skill la skill principal de ese paquete (y las demás que aporten),
   también en tareas pequeñas. Si ninguna encaja, busca en la lista de skills instaladas.
3. Termina la respuesta con una línea: "Skills usadas: ...".
TXT
