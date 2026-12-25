---
name: {{SKILL_PREFIX}}-arquitectura
description: >-
  Define la arquitectura técnica de un juego {{BRAND_NAME}} y selecciona el motor óptimo para Android
  usando la matriz híbrida (Kotlin + Jetpack Compose, Godot 4 para 2D acción / 3D estilizado, o
  Unity opcional para 3D complejo). Diseña estructura de carpetas, persistencia, Firebase,
  estrategia de testing y criterios de rendimiento antes de aprobar la Puerta 1.
---

# `{{SKILL_PREFIX}}-arquitectura` — Selección de Motor y Arquitectura Técnica

Esta skill evita forzar el mismo stack en todos los juegos: evalúa cada propuesta de `{{SKILL_PREFIX}}-idea` y recomienda el motor más eficiente para mantener calidad, rendimiento y velocidad de desarrollo con IA.

---

## 1. Flujo de trabajo

1. Leer `01_*.md`, `02_*.md` y `03_PROPUESTA_{{BRAND_UPPER}}.md` del juego.
2. Evaluar el motor usando [references/matriz-motores.md](./references/matriz-motores.md):
   - **Kotlin + Jetpack Compose:** puzzles, tableros, lógica, cartas, juegos *turn-based* y 2D impulsado por UI.
   - **Godot 4:** 2D con física/partículas/cámara o **3D ligero / estilizado / minimalista** (excelente tamaño de APK y muy cómodo para editar escenas/scripts con IA).
   - **Unity (opcional):** solo cuando el juego requiera 3D realista/complejo, plugins muy específicos o un ecosistema de assets pesados.
3. Generar **`04_ARQUITECTURA.md`** dentro de `<juego>/` cubriendo:
   - **Motor elegido y justificación** (incluyendo 1 alternativa descartada y por qué).
   - **Estructura de carpetas y módulos** (separando lógica pura de juego, presentación/escenas, datos/guardado y servicios).
   - **Persistencia local** (guardado automático de partida, preferencias de idioma/tema/audio, estadísticas).
   - **Firebase compartido (`{{FIREBASE_PROJECT_ID}}`):**
     - `project_number`: `{{FIREBASE_PROJECT_NUMBER}}`.
     - Colecciones prefijadas: `<juego>_profiles` y `<juego>_monthly_leaderboard` (o `enabled: false` si el juego es 100% offline sin ranking).
     - En **Godot 4 / Unity**, documentar si se usará SDK/plugin nativo o REST API liviana con Auth anónima.
   - **Estrategia de tests automatizados** (lógica del core, generación, estrellas, XP/recompensas).
   - **Presupuesto técnico:** `minSdk 24` (o el requerido por el motor), objetivo de FPS (`60` constante), tamaño estimado de APK y soporte offline.
4. Actualizar `game.json` (`engine`, `dimension`, `firebase`, `phases.arquitectura`).

---

## 2. Puerta Humana 1 (`gate1_concept_engine`)

Antes de pasar a crear código del proyecto:
- Presentar el resumen del **concepto**, **alcance MVP** y **motor elegido** (con pros/contras clave y herramientas necesarias en esta PC).
- **Pedir aprobación explícita al usuario.** Al recibirla, marcar `gates.gate1_concept_engine.approved = true` con fecha en `game.json`.
- Siguiente paso recomendado: **`{{SKILL_PREFIX}}-diseno`** (GDD, paleta/temas y mockups UI).
