# Claude-Videos

Proyecto para crear videos cortos de dinero/mentalidad al estilo de @neruummm, trabajando con Claude Code.

## Empezar desde otra computadora
```powershell
git clone https://github.com/briangarcia940629-glitch/Claude-Videos.git
cd Claude-Videos
powershell -ExecutionPolicy Bypass -File .\setup_tools.ps1   # descarga ffmpeg y yt-dlp (~600 MB, no están en el repo)
npm install                                                   # solo si usas animación con canvas
claude                                                        # abre Claude Code aquí; las skills de .claude/skills se cargan solas
```
Para continuar: pídele a Claude "lee AVANCE.md y seguimos".

## Contenido
- `AVANCE.md` — estado del proyecto y pendientes (**empezar por aquí**).
- `FORMATO_VIDEOS.md` — cómo deben ser los videos.
- `estilo_referencia.md` — análisis del estilo visual; `referencias_visuales/` — hojas de fotogramas.
- `Videos referencia/` — 30 videos de referencia.
- `.claude/skills/` — skills `video-guion`, `video-audio-sync`, `video-musica-referencia`.
- `setup_tools.ps1` — descarga las herramientas.

Los archivos de salida pesados (`tools/`, `work/`, `node_modules/`) están en `.gitignore`.
