---
name: {{SKILL_PREFIX}}-diseno
description: >-
  Diseña el GDD ligero, la progresión (1-3 estrellas, niveles XP y recompensas), los textos
  bilingües ES/EN, la paleta/temas de color flexibles (Dark/Light base + acentos extendidos o
  temas extra opcionales) y los mockups visuales en stitch_design/ antes de programar.
  Cierra la Puerta Humana 2 (gate2_design_palette_ui).
---

# `{{SKILL_PREFIX}}-diseno` — GDD, Estética Flexible y Diseño de Pantallas

**Regla de oro:** **NO** crear el proyecto Gradle/Godot/Unity ni escribir lógica de juego hasta que el usuario apruebe explícitamente el diseño y la paleta en la **Puerta 2**.

---

## 1. Pregunta obligatoria de color y temas (antes de cerrar diseño)

Siguiendo `{{SKILL_PREFIX}}-studio/references/brand-core.md` y [references/paletas-y-temas.md](./references/paletas-y-temas.md), **preguntar siempre al usuario** cuál prefiere para este juego:
1. **Solo clásico {{BRAND_NAME}}:** Dark (`{{BG_DARK}}`) + Light (`{{BG_LIGHT}}`) con acento **Ámbar `{{ACCENT_DARK}}`**.
2. **Clásico + acentos extendidos:** mantener la UI de sistema sobria, pero sumar colores semánticos para fichas, combos, peligros, energía o materiales 3D.
3. **Temas de color extra seleccionables:** ofrecer temas adicionales en Ajustes (ej. *Esmeralda*, *Cobalto*, *Terracota*, *Alto Contraste*, *Blueprint* o desbloqueables por nivel/estrellas).

Registrar la decisión en `game.json` (`theme.primaryAccent`, `theme.extendedPalette`, `theme.extraThemes`).

---

## 2. Entregables obligatorios

Dentro de `<juego>/`:
1. **`05_GDD.md`** (resumido y accionable):
   - Reglas finales, estados de partida y condiciones de victoria/derrota.
   - Sistema de **1–3 estrellas** (criterios claros por nivel/modo).
   - Sistema de **niveles por XP** y **recompensas alternadas** (consumibles/ayudas del juego, stock inicial y aviso en `0`).
   - Estrategia de **audio, vibración háptica y *juice*** (partículas, micro-zoom, *screen shake* sutil si aplica).
   - Alcance **bilingüe ES/EN** (convenciones de texto conciso para evitar truncamiento).
   - Lista de pantallas adaptadas al género.
2. **`stitch_design/<juego>_design_system.md`** — Tokens de color aprobados (dark, light y temas extra si aplican), tipografías (`{{FONT_DISPLAY}}`, `{{FONT_UI}}`, `{{FONT_MONO}}`), badges (`{{BADGE_1_ES}}`, `{{BADGE_2_ES}}`), contraste y diseño del ícono `*{{GAME_SUFFIX}}` (`64×64`).
3. **Mockups de pantallas principales** en `stitch_design/` (`screen.png` / `code.html` exportados con Stitch o equivalentes visuales).

---

## 3. Pantallas obligatorias base (adaptables al género)

1. **Splash** — Isotipo {{BRAND_NAME}} + `<Juego>{{GAME_SUFFIX}}` + tagline + badges `{{BADGE_1_ES}}` / `{{BADGE_2_ES}}`.
2. **Menú Principal** — `Continuar` (si hay partida guardada), resumen de nivel/estrellas/inventario, selector de modos/niveles y **barra inferior centrada** con `Estadísticas`, `Ranking` y `Ajustes`.
3. **Partida** — Header compacto (timer/métrica monoespaciada, pausa), escenario/tablero interactivo con alto contraste y barra de herramientas si aplica.
   - Overlays: **Pausa**, **Victoria**, **Derrota / Sin movimientos** y **Subida de nivel** (mostrando recompensa).
4. **Estadísticas** — Nivel, barra de XP, jugadas/ganadas, racha y mejores tiempos/puntajes.
5. **Ranking mensual** — Conectado a Firebase (si `firebase.enabled` es `true`).
6. **Ajustes** — Nombre, idioma (`ES`/`EN`), tema oscuro/claro (**+ temas de color extra si se aprobaron**), ayudas, sonido, háptica, acceso a **Calificar y Donar** y a **Acerca de {{BRAND_NAME}}**.
7. **Calificar y Donar (`RateAndDonate`)** — Desde Ajustes, Acerca de y Victoria.
8. **Acerca de {{BRAND_NAME}} (`About`)** — Descripción, versión, badges de confianza y botón **Apoyar / Donar**.

*(En juegos 3D o de acción pura, el menú y overlays pueden ir flotando sobre la escena viva o con blur oscuro, siempre conservando legibilidad y acceso a las pantallas obligatorias).*

---

## 4. Puerta Humana 2 (`gate2_design_palette_ui`)

- Presentar al usuario: `05_GDD.md`, el design system con la **paleta/temas** elegidos y las **pantallas diseñadas**.
- **Detenerse y esperar aprobación explícita.** Al aprobar, marcar `gates.gate2_design_palette_ui.approved = true` y `theme.approvedByUser = true` en `game.json`.
- Siguiente paso: **`{{SKILL_PREFIX}}-desarrollo`**.
