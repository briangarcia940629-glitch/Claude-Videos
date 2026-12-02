# Formato de los videos (basado en @neruummm)

## Qué son
Videos cortos explicativos de **dinero, finanzas y mentalidad**, en animación 2D de motion graphics con voz en off. Una sola idea por video, expresada con una frase gancho (ej. "Ser pobre es carísimo", "Si te alcanza justo, no te alcanza").

## Especificaciones técnicas (para los nuestros)
| Dato | Valor |
|---|---|
| Resolución | 1080x1920 (vertical, TikTok/Reels/Shorts) |
| Fotogramas | 30 fps |
| Códec | H.264 + AAC |
| Duración | 60–90 s (las referencias van de 39 a 105 s, la mayoría 76–105 s) |
| Audio | voz en off + música de fondo con ducking (música baja mientras habla) + efectos suaves |

## Estructura del guion
1. **Gancho** (0–5 s): afirmación fuerte o pregunta que choca con lo que la gente cree.
2. **Desarrollo** (5–70 s): 1 idea por escena, con ejemplo concreto y cifras (comparación pobre vs. rico, tienda, monedas, línea de tiempo).
3. **Cierre** (últimos 5–10 s): frase memorable que repite la idea del gancho.
- Escenas de **3–6 s**. Tabla de escenas: nº, texto de la voz, elemento visual, animación.
- Tono: directo, en segunda persona ("tú"), frases cortas. Español neutro.

## Estilo visual
Ver `estilo_referencia.md` y las hojas de `referencias_visuales/`.
- Fondo negro (#000/#050505) con glow suave; todo en blanco, línea fina tipo contorno.
- Muñeco blanco = "tú"; figuras grises = los demás.
- Etiquetas en píldora (blanco con texto negro), rótulos en mayúsculas pequeñas, cifras grandes que cuentan.
- Acento de color opcional y puntual (dorado #F5B73B para monedas).
- Subtítulos: palabra o frase corta, centrados, blanco.
- Transiciones rápidas (barrido/glitch/desenfoque); cámara casi fija.

## Flujo de producción
1. Skill `video-guion` → guion + tabla de escenas.
2. El usuario envía el audio de la narración.
3. Skill `video-audio-sync` → recorta silencios y sincroniza audio + animación + música.
4. Skill `video-musica-referencia` → música de fondo (revisar derechos; ofrecer alternativas libres).
5. Animación con la skill `animated-explainer-video` (canvas por código, `@napi-rs/canvas`).
6. Exportar con ffmpeg a 1080x1920, 30 fps.
