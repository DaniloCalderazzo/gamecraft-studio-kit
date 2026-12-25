---
name: {{SKILL_PREFIX}}-idea
description: >-
  Primera fase de un juego {{BRAND_NAME}}: transforma tanto un juego existente de referencia
  (investigación web profunda, reglas, puntuación, catálogo, quejas/RNG/publicidad) como una idea
  suelta original en una propuesta clara lista para evaluar motor ({{SKILL_PREFIX}}-arquitectura) y diseño ({{SKILL_PREFIX}}-diseno).
  Usar cuando el usuario pida analizar un juego de referencia o bajar a tierra una idea nueva para {{BRAND_NAME}}.
---

# `{{SKILL_PREFIX}}-idea` — Ideación e Investigación de Juegos de Referencia

Esta skill unifica el inicio de todo juego **{{BRAND_NAME}}**, sin importar si nace de un título existente o de una idea original. Reemplaza a la antigua `{{BRAND_SLUG}}-analisis`.

---

## 1. Dónde guardar los resultados

Crear o usar la carpeta en minúsculas y sin espacios:
`{{WORKSPACE_DIR}}\<juego>\`

Usar las plantillas en [references/plantillas.md](./references/plantillas.md).

---

## 2. Dos modos de entrada

### Modo A — Juego de referencia (`entryMode: "reference"`)
Ejecutar búsquedas web paralelas para cubrir:
1. **Reglas y jugabilidad base:** tablero/escenario (2D o 3D), controles, objetivo, condición de victoria y *Game Over*, límites de tiempo/movimientos.
2. **Puntuación y retención:** puntos base, multiplicadores, combos/rachas, bonificaciones, progresión y dificultad.
3. **Modos y funcionalidades:** clásico/infinito, niveles/campaña, desafío diario, temas/skins, ayudas/power-ups, soporte offline, audio/háptica.
4. **Catálogo de elementos / piezas / tableros:** lista técnica relevante para implementar (formas, fichas, enemigos, niveles, físicas u obstáculos).
5. **Reseñas, UX y debilidades:** quejas reales (anuncios invasivos, *pay-to-win*, suscripciones, RNG injusto, fricción de UX). Estos puntos definen la **ventaja diferencial de {{BRAND_NAME}}**.

Salidas obligatorias:
- `01_ANALISIS_GENERAL.md`
- `02_CATALOGO_<ELEMENTOS>.md` (ej. `02_CATALOGO_PIEZAS.md`, `02_CATALOGO_NIVELES.md`)
- `03_PROPUESTA_{{BRAND_UPPER}}.md`

### Modo B — Idea suelta / original (`entryMode: "original_idea"`)
Cuando el usuario trae solo un concepto, género o mecánica:
1. Formular preguntas breves (si faltan definiciones clave) para acotar **fantasía del jugador**, **core loop de 10–30 segundos**, **duración de sesión**, **dimensión (2D / 3D)** y **tipo de controles**.
2. Definir el **diferenciador {{BRAND_NAME}}** (por qué es limpio, rápido, disfrutable offline y mejor sin anuncios).
3. Delimitar **MVP v1.0** vs. **backlog v1.x** para evitar sobre-alcance (*scope creep*).
4. Identificar riesgos técnicos (física, cámara 3D, generación procedural, balance).

Salidas obligatorias:
- `01_CONCEPTO_JUEGO.md`
- `02_MECANICAS_CORE.md`
- `03_PROPUESTA_{{BRAND_UPPER}}.md`

---

## 3. Reglas de calidad

- Separar siempre hechos verificados del juego original vs. mejoras propuestas para **{{BRAND_NAME}}** (no inventar métricas no comprobadas).
- Mantener la propuesta abierta a **motor óptimo** (`Kotlin + Compose`, `Godot 4` o `Unity`) y a **paleta/temas** flexibles (no forzar Kotlin ni ámbar exclusivo en esta etapa).
- Actualizar `<juego>/game.json` (`entryMode`, `dimension`, `phases.idea`) si existe.

---

## 4. Transición

1. Entregar un resumen corto con enlaces clicables a los 3 archivos generados.
2. Proponer avanzar a **`{{SKILL_PREFIX}}-arquitectura`** para evaluar el motor óptimo y cerrar la **Puerta 1 (Concepto y Motor)**.
