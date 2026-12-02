---
name: video-audio-sync
description: Procesa el audio de narración del usuario, corta silencios, y sincroniza voz, video y música de fondo con ffmpeg. Úsala cuando el usuario envíe el audio de la narración o pida montar/sincronizar/mezclar un video.
---

# Audio, recorte de silencios y sincronización

Requiere `ffmpeg`/`ffprobe` (ver `tools/` del proyecto o PATH). Si faltan, pedir permiso al usuario para instalarlos; no improvisar.

## 1. Cortar silencios de la voz
```
ffmpeg -i voz.mp3 -af "silenceremove=start_periods=1:start_threshold=-40dB:start_silence=0.05:stop_periods=-1:stop_threshold=-40dB:stop_duration=0.35:stop_silence=0.15,loudnorm=I=-16:TP=-1.5" -ar 44100 -ac 1 voz_limpia.wav
```
- `stop_duration` = silencio mínimo a recortar (0,35 s); `stop_silence` = pausa que se deja (0,15 s) para que respire.
- Verificar con `ffmpeg -i voz_limpia.wav -af silencedetect=noise=-35dB:d=0.15 -f null -` y `ffprobe -show_entries format=duration`.
- Dejar 0,3 s de cola al final.

## 2. Mapear frases a tiempos
Los intervalos entre pausas restantes son frases. Contarlos y compararlos con las frases del guion (`guiones/*.md`). Si coinciden, cada escena = su intervalo (cortes del video en las pausas). Si no, avisar. No hay reconocimiento de voz: el resaltado palabra a palabra de subtítulos se reparte proporcional a la longitud de cada palabra; decirlo en la entrega.

## 3. Mezcla
- Música: `musica/*.mp3` elegida (ver `video-musica-referencia`), recortada/en bucle a la duración de la voz, con fade-out de 1,5 s.
- Ducking: 
```
ffmpeg -i voz_limpia.wav -i musica.mp3 -filter_complex "[1:a]volume=0.30,aloop=loop=-1:size=2e9,atrim=0:DUR,afade=t=out:st=DUR-1.5:d=1.5[m];[m][0:a]sidechaincompress=threshold=0.03:ratio=8:attack=20:release=300[d];[0:a][d]amix=inputs=2:normalize=0,loudnorm=I=-15:TP=-1.5" mezcla.wav
```
(sustituir DUR por la duración en segundos).
- Voz siempre dominante; pico < 0,93.

## 4. Montaje final
- La duración del audio fija la del video. Si hay clips de video del usuario, recortarlos/ordenarlos por escena y usar `-shortest`.
```
ffmpeg -i video.mp4 -i mezcla.wav -map 0:v -map 1:a -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -shortest salida/final.mp4
```
- Formato 1080x1920, 30 o 60 fps. Verificar con ffprobe: resolución, fps, duración video ≈ duración audio (±0,05 s).
- Para animación 2D generada por código usar además la skill `animated-explainer-video`.
- Entregar: ruta del archivo, duración, qué silencios se recortaron (segundos totales) y cualquier aproximación.
