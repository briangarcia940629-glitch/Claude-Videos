---
name: video-musica-referencia
description: Analiza los videos de "Videos referencia", identifica su música de fondo, la busca y descarga para usarla como fondo en los videos del usuario. Úsala cuando pidan buscar/descargar/usar la música de los videos de referencia o analizar su estilo.
---

# Música y estilo de los videos de referencia

Requiere `ffmpeg` y `yt-dlp` (carpeta `tools/` o PATH). Si faltan, pedir permiso al usuario para descargarlos; no usar rodeos si se deniega.

## 1. Extraer audio y estilo
- Por cada mp4 de `Videos referencia/`: `ffmpeg -i X.mp4 -vn -ar 44100 -ac 2 work/X.wav`.
- Estilo: duración, resolución, fps, y 6 fotogramas (`-vf fps=1/5,scale=360:-1`) en hoja de contactos para describir tipografía, subtítulos, ritmo de cortes, colores. Guardar resumen en `estilo_referencia.md`.

## 2. Identificar la música
1. Separar la música de la voz si es posible (ffmpeg no lo hace bien; usar los tramos sin voz, entre frases).
2. Probar reconocimiento (p. ej. `shazamio` vía Python 3 real, o el nombre del sonido en la descripción/metadata: `yt-dlp -j <url>` devuelve `track`/`artist` cuando existe).
3. Si los videos son de TikTok, el "sonido original" suele aparecer en la metadata; buscar ese nombre.
4. Si varios videos comparten pista, anotarlo. Reportar una tabla: video → pista/artista → confianza (alta/media/baja). **No inventar**: si no se identifica, decirlo y ofrecer alternativas del mismo género.

## 3. Descargar
```
yt-dlp -x --audio-format mp3 --audio-quality 0 -o "musica/%(title)s.%(ext)s" "ytsearch1:<artista> <pista> audio"
```
- Guardar en `musica/` con nombre `artista - pista.mp3` y registrar fuente en `musica/FUENTES.md`.
- Avisar al usuario: la música comercial tiene derechos de autor; en TikTok/Reels se debe usar desde la biblioteca de sonidos de la plataforma, y en YouTube puede generar reclamos. Ofrecer pistas libres (YouTube Audio Library, Pixabay) como alternativa.

## 4. Uso
La mezcla la hace la skill `video-audio-sync` (música a ~30 % con ducking bajo la voz).
