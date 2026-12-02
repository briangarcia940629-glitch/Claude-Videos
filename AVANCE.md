# Avance del proyecto de videos (guardado 2026-12-01)

## Objetivo del usuario
Crear videos cortos al estilo de `Videos referencia/` (cuenta TikTok @neruummm, tema dinero/finanzas/mentalidad). Flujo acordado:
1. Claude escribe el **guion** (primero).
2. El usuario envía el **audio de la narración**.
3. Claude **corta silencios**, **sincroniza** audio + video + música de fondo.
4. Claude **busca y descarga la música** de los videos de referencia y la usa de fondo.

## Hecho hasta ahora
- Skills creadas en `.claude/skills/`:
  - `video-guion`: guion con gancho, desarrollo y cierre, más tabla de escenas.
  - `video-audio-sync`: recorte de silencios, ducking y montaje con ffmpeg.
  - `video-musica-referencia`: analizar referencias, identificar música y descargarla.
  - Ya existía la skill global `animated-explainer-video` (animación 2D por código).
- Herramientas portables descargadas en `tools/`: `ffmpeg.exe`, `ffprobe.exe`, `ffplay.exe` y `yt-dlp.exe`. Se usan con `$env:Path="<carpeta>\tools;$env:Path"`.
- Análisis inicial (ffprobe) de `Videos referencia/`: **16 videos**, copiados a `work/v1..v16.mp4` (se pueden borrar, son duplicados).
  - v1, v2, v3, v5: vertical 576x1024; el resto horizontal 1024x576. Todos a 30 fps, H.264 + AAC.
  - Duraciones: de 39 s a 105 s (mayoría entre 76 y 105 s).
  - Los metadatos locales **no traen la música**.

## Pendiente
1. **Identificar la música**: la consulta con yt-dlp a TikTok (`https://www.tiktok.com/@neruummm/video/<ID>`, con el ID del final de cada nombre de archivo, usando `-O "%(track)s | %(artist)s"`) fue interrumpida por el usuario y **no se ejecutó**. Si no sale el dato, probar reconocimiento de audio. Hoy no hay Python real (solo el acceso directo de la Store).
2. Hoja de contactos de fotogramas (`ffmpeg -vf fps=1/5,scale=360:-1,tile=...`) para describir el estilo visual y guardarlo en `estilo_referencia.md`.
3. Descargar la música a `musica/` y anotar fuentes en `musica/FUENTES.md`. Avisar sobre derechos de autor y ofrecer alternativas libres.
4. **El usuario debe decir el tema del primer guion.** El archivo `explicacion_sistema_academico.txt` es de otro tema (sistema académico), no de estos videos.
5. Cuando haya guion y audio: ejecutar `video-audio-sync`.

## Actualización 2026-12-02
- `tools/` recreada (ffmpeg, ffprobe, ffplay, yt-dlp).
- Análisis de estilo hecho: ver `estilo_referencia.md`. Hojas de contactos en `work/sheet_*.jpg`.
- Sigue pendiente: música (TikTok/yt-dlp), tema del primer guion, audio del usuario.

## Notas
- Responder siempre en español.
- Las consultas a TikTok y descargas externas pidieron confirmación; confirmar con el usuario antes de repetirlas.
- `tools/` pesa ~600 MB; no subirlo a ningún sitio.
