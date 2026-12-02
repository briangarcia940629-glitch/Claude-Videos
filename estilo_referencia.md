# Estilo visual de referencia (@neruummm) — análisis 2026-12-02

Basado en hojas de contactos de 6 videos (v1, v3, v5, v12, v20, v30) de `Videos referencia/`.

## Look general
- **Animación 2D explicativa**, hecha con motion graphics, no con video real.
- **Fondo negro** casi puro, con un leve resplandor (glow) y viñeta.
- **Monocromo**: blanco sobre negro. Líneas finas tipo contorno (outline) y siluetas blancas rellenas para las personas.
- **Color solo como acento y en pocos videos.** Ejemplo: el video de "Misma paga" (v5) usa luces de discoteca de colores, un árbol verde con monedas doradas y maceta terracota. En el resto, todo es blanco.
- Tipografía sans-serif geométrica, en mayúsculas pequeñas con espaciado amplio para etiquetas.

## Elementos recurrentes
- **Personaje:** un muñeco de palitos o silueta blanca (cabeza redonda). Es "tú" / "persona promedio"; los demás van en gris.
- **Etiquetas tipo píldora** (fondo blanco, texto negro): "IMAGINA", "PEOR CAFÉ", "DÍA 1", "SIGUE AHÍ · 5 AÑOS", "MÁS GRANDE".
- **Rótulos pequeños en mayúsculas** sobre o bajo los objetos: "PERSONAS QUE PASAN", "AL DÍA", "PEDIDOS", "DINERO".
- **Cifras grandes y brillantes** ($80, $0, 84 %, $1,000,000, "DÍA 293") que cuentan hacia arriba o abajo.
- **Íconos de línea:** taza, tienda con toldo, ojo, carrito tachado, cronómetro, pila de monedas, nube de pensamiento con "$", calendario.
- **Metáforas visuales:** tienda → "personas que pasan"; pila de monedas por oficio; pirámide de ladrillos con $1,000,000 y rayos de luz; línea de tiempo 2021-2026.
- **Nubes de pensamiento** con "$" para la idea de "pensar en dinero".
- **Subtítulo de una palabra o frase** sobre la escena (v5: "mentalidad."), centrado, en blanco.

## Ritmo y composición
- Una idea por escena. Cada escena es un **cambio de plano rápido** (~3–6 s), con transiciones de barrido o glitch/desenfoque entre ellas.
- Elementos que aparecen con **pop/escala o dibujo de trazo**, luego **desvanecen o se deslizan** fuera.
- Cámara casi fija; movimiento en los objetos, no en la cámara.
- Humor visual sencillo (tachar con X, personaje que cae, contador que sube).

## Formato
- v1, v3: vertical 576x1024. v5: vertical 1080x1920 (21 s). v12, v20, v30: horizontal 1024x576.
- 30 fps, H.264 + AAC. Duración típica de 75 a 90 s.
- **Para publicar en TikTok conviene hacer los nuestros en vertical 1080x1920 a 30 fps.**

## Cómo replicarlo
- Skill global `animated-explainer-video` (animación 2D por código) + `@napi-rs/canvas` (ya está en `package.json`).
- Paleta: fondo #000 / #050505, blanco #FFFFFF, gris #888, acento opcional dorado #F5B73B.
- Guion en escenas cortas con 1 ícono o cifra por escena (ver skill `video-guion`).

## No analizado aún
- Música y efectos de sonido (los metadatos locales no la traen).
- Voz en off: tono, velocidad y si lleva subtítulos palabra por palabra en los videos horizontales.
