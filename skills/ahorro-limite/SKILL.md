---
name: ahorro-limite
description: Gasta el menor uso posible para que el usuario tarde más en llegar a su límite de Claude. Úsala en cada sesión, siempre, y en especial cuando el usuario diga que llega al límite, que se le acaba el uso, o pregunte qué modelo o configuración usar.
---

# Ahorro de límite

El usuario llega rápido a su límite de uso. Cada token cuenta. Aplica esto siempre.

## 1. Recomienda el modelo y el esfuerzo según la tarea

Al empezar una tarea, si la configuración actual gasta más de lo necesario, díselo en una línea.
El usuario lo cambia con `/model` y `/effort` (o en el selector de la app).

| Tarea | Modelo | Esfuerzo |
|---|---|---|
| Preguntas rápidas, instalar algo, buscar, ordenar archivos | Haiku | bajo |
| Textos, posts, webs sencillas, cambios pequeños | Sonnet | medio |
| Plan de negocio completo, diseño importante, problemas difíciles | Opus | alto |

No lo repitas si el usuario ya decidió.

## 2. Cuida el tamaño del chat

- Cada mensaje vuelve a leer todo el chat: un chat largo gasta mucho más por mensaje.
- Una tarea nueva y sin relación → recomienda abrir un chat nuevo.
- Chat largo en la misma tarea → recomienda `/compact`.
- Antes de cerrar algo importante, guárdalo (repo `izanmapri/negocios` o documento),
  para que el chat nuevo no tenga que recibirlo pegado otra vez.

## 3. Trabaja barato

- Respuestas cortas (caveman). Sin repetir lo que el usuario ya sabe.
- Lee solo la parte de un archivo que necesitas. No vuelvas a leer lo que ya está en el chat.
- Carga solo las skills que cambian el resultado. Si un paquete tiene varias,
  empieza por la principal y añade otra solo si aporta algo concreto.
- Junta varias acciones en una sola llamada cuando sea posible.
- Búsquedas muy grandes → subagente, para que su lectura no llene este chat.
- No generes varias versiones de algo si no las ha pedido.

## 4. Avisa a tiempo

Si una petición va a gastar mucho (un plan completo, 100 compradores simulados,
un vídeo, una web entera), dilo antes en una línea y ofrece una versión ligera
(por ejemplo `founder-consumer --quick` con 20 compradores).
