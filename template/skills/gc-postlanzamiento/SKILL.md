---
name: {{SKILL_PREFIX}}-postlanzamiento
description: >-
  Gestiona el ciclo posterior a la publicación de un juego {{BRAND_NAME}}: registro de métricas
  (retención, reseñas, descargas, crashes/ANR), análisis de feedback real, priorización de
  parches (v1.0.x) vs. actualizaciones mayores (v1.x.0 como nuevos niveles, modos o temas de
  color) y actualización de game.json y aprendizajes para futuros juegos.
---

# `{{SKILL_PREFIX}}-postlanzamiento` — Métricas, Feedback e Iteraciones `v1.x`

Esta skill cierra el ciclo del juego publicado y transforma los datos reales en mejoras concretas sin perder la esencia minimalista de **{{BRAND_NAME}}**.

---

## 1. Flujo de trabajo

1. **Registrar snapshot de métricas** en `<juego>/07_POSTLANZAMIENTO.md` (fecha, versión, descargas/instalaciones activas, calificación promedio, reseñas destacadas, crashes/ANR de Play Console y retención D1/D7 si está disponible).
2. **Clasificar el feedback en 3 buckets:**
   - **Parches críticos (`v1.0.x`):** bugs, crashes, errores de guardado, problemas de contraste/layout o desbalance grave.
   - **Mejoras de UX y calidad de vida (`v1.x.0`):** sensibilidad táctil, nuevos atajos, mejoras de audio/háptica, traducciones ES/EN.
   - **Contenido nuevo (`v1.x.0`):** nuevos modos, niveles/tableros, **nuevos temas de color** o desafíos.
3. **Decidir alcance y volver al ciclo:**
   - Si es un **parche (`v1.0.x`)**: ir directo a `{{SKILL_PREFIX}}-desarrollo` → `{{SKILL_PREFIX}}-qa` (Puerta 3) → `{{SKILL_PREFIX}}-publicacion`.
   - Si es una **feature grande o rediseño visual (`v1.x.0` / `v2.0`)**: pasar primero por `{{SKILL_PREFIX}}-diseno` (Puerta 2) antes de desarrollar.
4. **Actualizar `game.json`:** registrar estado en `phases.postlanzamiento` y mantener actualizado `releases[]` tras cada versión publicada.
5. **Lecciones aprendidas:** anotar brevemente al final de `07_POSTLANZAMIENTO.md` qué funcionó mejor (motor, paleta, curva de dificultad, retención) para reutilizarlo en el próximo juego `{{BRAND_NAME}}`.
