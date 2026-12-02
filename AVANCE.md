# Avance del proyecto de videos
Última actualización: 2026-12-02. (Sesión anterior: 2026-12-01.)

## Objetivo del usuario
Crear videos cortos al estilo de `Videos referencia/` (cuenta TikTok @neruummm, tema dinero/finanzas/mentalidad). Formato completo en `FORMATO_VIDEOS.md`. Flujo acordado:
1. Claude escribe el **guion** (primero).
2. El usuario envía el **audio de la narración**.
3. Claude **corta silencios**, **sincroniza** audio + video + música de fondo.
4. Claude **busca y descarga la música** de los videos de referencia y la usa de fondo.

## Hecho
- Skills en `.claude/skills/`: `video-guion`, `video-audio-sync`, `video-musica-referencia`. (Existe además la skill global `animated-explainer-video`.)
- Análisis técnico (ffprobe) de las referencias: la mayoría horizontal 1024x576, algunas verticales (576x1024; una de 1080x1920); 30 fps, H.264 + AAC; 39–105 s.
- **Análisis de estilo visual** (2026-12-02): ver `estilo_referencia.md` y `referencias_visuales/` (hojas de fotogramas de 6 videos). Resumen: animación 2D, fondo negro, línea blanca fina, muñeco blanco = "tú", etiquetas en píldora, cifras grandes, escenas de 3–6 s.
- **Formato de los videos** definido: `FORMATO_VIDEOS.md` (nuestros videos: 1080x1920, 30 fps, 60–90 s).
- Herramientas (ffmpeg, ffprobe, ffplay, yt-dlp) descargadas en `tools/` (local). Se recrean con `setup_tools.ps1`.
- **Repo en GitHub** (público): https://github.com/briangarcia940629-glitch/Claude-Videos con todo el proyecto y los 30 videos de referencia. `README.md` explica cómo clonarlo y seguir desde otra PC.
- Se quitó del repo `explicacion_sistema_academico.txt` (era de otro proyecto; queda solo en la PC local y en el primer commit).

## Pendiente
1. **El usuario debe decir el tema del primer guion** (puede ser una frase de las referencias o una idea nueva).
2. **Identificar la música**: consulta a TikTok con yt-dlp (`https://www.tiktok.com/@neruummm/video/<ID>`, ID al final del nombre de cada archivo, `-O "%(track)s | %(artist)s"`). Nunca se ejecutó; **pedir confirmación antes**. Si no sale el dato, probar reconocimiento de audio (no hay Python real, solo el acceso directo de la Store).
3. Descargar la música a `musica/` y anotar fuentes en `musica/FUENTES.md`. Avisar sobre derechos de autor y ofrecer alternativas libres.
4. Analizar voz en off (tono, ritmo, subtítulos) y efectos de sonido de las referencias.
5. Cuando haya guion y audio: ejecutar `video-audio-sync`.
6. Decidir si el repo pasa a privado (contiene videos de @neruummm; se cambia en GitHub → Settings → Change visibility).

## Notas
- Responder siempre en español.
- Descargas externas y consultas a TikTok piden confirmación.
- `tools/` pesa ~600 MB: no está en el repo (`.gitignore`).
- Commits con el correo noreply de GitHub, no el personal.
