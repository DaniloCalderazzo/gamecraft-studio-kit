---
name: {{SKILL_PREFIX}}-studio
description: >-
  Orquestador maestro del ecosistema {{BRAND_NAME}} para crear juegos Android 2D y 3D de principio a fin
  (desde una idea suelta o un juego de referencia hasta la publicación en Google Play, web de {{BRAND_NAME}}
  y seguimiento post-lanzamiento). Coordina la suite modular {{SKILL_PREFIX}}-*, gestiona el archivo game.json por
  proyecto y hace cumplir las 3 Puertas Humanas obligatorias y el núcleo de marca {{BRAND_NAME}}.
  Usar siempre que el usuario quiera iniciar un juego nuevo, planificar el pipeline completo o retomar
  un proyecto dentro de aplicaciones-{{BRAND_NAME}}.
---

# `{{SKILL_PREFIX}}-studio` — Orquestador Maestro de Juegos {{BRAND_NAME}}

> **{{TAGLINE_ES}}**

Esta skill coordina las **7 fases operativas** de cualquier juego Android de **{{BRAND_NAME}}** en `{{WORKSPACE_DIR}}\`, manteniendo trazabilidad en `<juego>/game.json` y flexibilidad controlada en motores (2D/3D) y paletas de color.

---

## 1. Reglas inquebrantables

1. **Núcleo de marca fijo, estética flexible:** mantener siempre CamelCase (`{{BRAND_NAME}}`, `<Juego>{{GAME_SUFFIX}}`), minimalismo, tipografías oficiales, badges `{{BADGE_1_ES}}` / `{{BADGE_2_ES}}`, soporte bilingüe `ES`/`EN`, modo oscuro + claro y **cero publicidad / cero trackers**. Permitir acentos extendidos y temas de color extra por juego **solo si el usuario los aprueba en la Puerta 2** (ver [references/brand-core.md](./references/brand-core.md)).
2. **Motor óptimo según el juego (no cerrarse a Kotlin):** usar la matriz híbrida de `{{SKILL_PREFIX}}-arquitectura` (**Kotlin + Jetpack Compose**, **Godot 4** para 2D acción / 3D estilizado, o **Unity** opcional para 3D complejo).
3. **3 Puertas Humanas obligatorias** — no avanzar de fase ni crear el proyecto de código (Gradle / Godot / Unity) sin aprobación explícita del usuario:
   - **Puerta 1 (`gate1_concept_engine`):** Concepto, alcance MVP y **motor elegido** aprobados (`{{SKILL_PREFIX}}-idea` + `{{SKILL_PREFIX}}-arquitectura`).
   - **Puerta 2 (`gate2_design_palette_ui`):** GDD, **paleta / temas de color** y mockups/pantallas UI aprobados (`{{SKILL_PREFIX}}-diseno`).
   - **Puerta 3 (`gate3_qa_release`):** QA, tests, balance y build debug aprobados antes de firmar y publicar (`{{SKILL_PREFIX}}-qa`).
4. **Trazabilidad en `game.json`:** crear `<juego>/game.json` a partir de [references/game-template.json](./references/game-template.json) al iniciar un juego y actualizar `phases`, `gates` y `releases` tras cada hito.

---

## 2. Mapa de la suite `{{SKILL_PREFIX}}-*`

| Fase | Skill | Propósito | Puerta |
| --- | --- | --- | --- |
| 0 | `{{SKILL_PREFIX}}-studio` | Orquestación, `game.json`, núcleo de marca y enrutamiento | — |
| 1 | `{{SKILL_PREFIX}}-idea` | Idea suelta o investigación de juego de referencia → propuesta | — |
| 2 | `{{SKILL_PREFIX}}-arquitectura` | Matriz de motor (Kotlin / Godot 4 / Unity), datos, Firebase y tests | **Puerta 1** |
| 3 | `{{SKILL_PREFIX}}-diseno` | GDD, progresión, **paleta/temas de color** y mockups `stitch_design/` | **Puerta 2** |
| 4 | `{{SKILL_PREFIX}}-desarrollo` | Implementación por hitos, audio/háptica/juice, bilingüe y Firebase | — |
| 5 | `{{SKILL_PREFIX}}-qa` | Tests unitarios, checklist de marca/UX, balance y build debug | **Puerta 3** |
| 6 | `{{SKILL_PREFIX}}-publicacion` | AAB/APK release firmado, ficha Play Store ES/EN, privacidad y web {{BRAND_NAME}} | — |
| 7 | `{{SKILL_PREFIX}}-postlanzamiento` | Métricas, reseñas, crashes, parches `v1.0.x` y roadmap `v1.x` | — |

---

## 3. Procedimiento de arranque y enrutamiento

1. **Si el proyecto es nuevo:**
   - Definir carpeta en minúsculas sin espacios: `{{WORKSPACE_DIR}}\<juego>\`.
   - Crear `<juego>/game.json` desde [references/game-template.json](./references/game-template.json) marcando `entryMode`:
     - `"reference"` si parte de un juego existente → ir a `{{SKILL_PREFIX}}-idea` (modo Referencia).
     - `"original_idea"` si parte de una idea propia o suelta → ir a `{{SKILL_PREFIX}}-idea` (modo Idea Suelta).
2. **Si el proyecto ya existe:**
   - Leer `<juego>/game.json` (si existe) o inspeccionar la carpeta del juego (`01_*.md`, `stitch_design/`, `app/`, `project.godot`, etc.).
   - Identificar la última fase completada y la próxima Puerta pendiente.
   - Si una carpeta de juego ya existente aún no tiene `game.json`, proponer crearlo antes de seguir si se va a planificar una nueva versión.
3. **Referencia oficial de marca:**
   - Manual completo: `{{MANUAL_PATH}}`
   - Tokens JSON: `{{TOKENS_PATH}}`
   - Catálogo web: `{{WEB_CATALOG_PATH}}`

---

## 4. Cierre de cada fase

Al completar cualquier skill de la suite:
1. Actualizar el estado en `<juego>/game.json` (`phases.<fase>.status = "done"` y fecha si corresponde).
2. Si la fase cierra una Puerta Humana, presentar el resumen claro y **detenerse hasta recibir aprobación explícita**.
3. Indicar el siguiente paso recomendado y la skill `{{SKILL_PREFIX}}-*` correspondiente.
