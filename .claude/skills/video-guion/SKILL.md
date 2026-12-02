---
name: video-guion
description: Escribe el guion de un video corto vertical (TikTok/Reels/Shorts) al estilo de los videos de "Videos referencia". Úsala cuando el usuario pida un guion, idea o texto para narrar un video corto, antes de que exista el audio.
---

# Guion de video corto

Responder siempre en español.

## Pasos
1. Leer `Videos referencia/` (nombres de archivo = título + hashtags de cada video) para captar tema, tono y estructura. Si existe `estilo_referencia.md` en la carpeta del proyecto, leerlo (lo genera la skill `video-musica-referencia`).
2. Preguntar el tema solo si el usuario no lo dio.
3. Escribir el guion:
   - Duración objetivo 30–60 s ≈ 80–160 palabras (≈2,6 palabras/s).
   - Estructura: **gancho** (1.ª frase, ≤ 8 palabras, afirmación fuerte o contraintuitiva) → **desarrollo** (2–4 ideas cortas, una por frase) → **cierre** (frase memorable / llamada a la acción).
   - Frases cortas, una idea cada una, para que cada frase sea una pausa natural y una escena.
4. Entregar en dos formatos:
   - **Texto corrido en un solo párrafo, sin paréntesis ni acotaciones**, listo para pegar en un generador de voz.
   - **Tabla de escenas**: nº, frase, qué se ve en pantalla, efecto/transición sugerido.
5. Guardar en `guiones/<slug>.md` y esperar el audio del usuario. No generar video hasta recibirlo.
