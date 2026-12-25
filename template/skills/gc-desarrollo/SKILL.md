---
name: {{SKILL_PREFIX}}-desarrollo
description: >-
  Implementa un juego Android {{BRAND_NAME}} por hitos una vez aprobadas la Puerta 1 (Concepto y Motor)
  y la Puerta 2 (GDD, Paleta/Temas y UI). Soporta Kotlin + Jetpack Compose, Godot 4 (2D/3D) y
  notas base para Unity, integrando core loop, progresión de estrellas/XP, audio/háptica/juice,
  bilingüe ES/EN, temas de color aprobados, Firebase y nomenclatura automática de builds.
---

# `{{SKILL_PREFIX}}-desarrollo` — Implementación Iterativa del Juego

**Precondición obligatoria:** verificar en `<juego>/game.json` que `gates.gate1_concept_engine.approved` y `gates.gate2_design_palette_ui.approved` sean `true`. Si no lo son, detenerse y volver a la skill correspondiente.

---

## 1. Hitos recomendados de implementación

1. **Hito 1 — Base del proyecto y tema:**
   - Inicializar el proyecto según el motor aprobado (ver [references/guias-por-motor.md](./references/guias-por-motor.md)).
   - Configurar `packageId = {{PACKAGE_BASE}}.<juego>`, tipografías base, bilingüe `ES`/`EN`, modos `Dark`/`Light` y cualquier **acento extendido o tema extra** aprobado en `game.json`.
   - Configurar nomenclatura automática del build: `<AppName>-v<versionName>-<buildType>.apk`.
2. **Hito 2 — Core loop jugable + guardado local:**
   - Implementar lógica pura desacoplada de la UI (fácil de testear unitariamente).
   - Guardado automático de partida en curso, estadísticas y preferencias.
   - Reglas anti-frustración / validación exacta de victoria y derrota.
3. **Hito 3 — Progresión y pantallas obligatorias:**
   - Splash, Menú Principal (barra inferior centrada con `Estadísticas`, `Ranking`, `Ajustes`), Partida + overlays (`Pausa`, `Victoria`, `Derrota`, `Subida de nivel`), Estadísticas, Ajustes, **Calificar y Donar** y **Acerca de {{BRAND_NAME}}**.
   - Sistema de **1–3 estrellas**, **niveles por XP** y recompensas alternadas (consumibles/ayudas).
   - Centralizar enlaces en `BrandLinks` (`PLAY_STORE_URL`, `DONATE_URL`, `PRIVACY_POLICY_URL`).
4. **Hito 4 — Audio, háptica y *juice*:**
   - Efectos de sonido livianos y agradables (mutables desde Ajustes).
   - Vibración háptica sutil (configurable).
   - Animaciones/partículas/transiciones cortas y con propósito (sin ralentizar el ritmo ni drenar batería).
5. **Hito 5 — Firebase (si `firebase.enabled == true`):**
   - Registrar `{{PACKAGE_BASE}}.<juego>` en el proyecto compartido `{{FIREBASE_PROJECT_ID}}` (`project_number: {{FIREBASE_PROJECT_NUMBER}}`) y colocar `google-services.json` (gitignored).
   - Usar siempre colecciones prefijadas (`<juego>_profiles`, `<juego>_monthly_leaderboard`).
   - Manejar siempre el modo offline sin romper la partida.

---

## 2. Reglas técnicas transversales

- **Cero secretos en git:** `google-services.json`, `keystore.properties` y `*.jks`/`*.keystore` siempre en `.gitignore`.
- **Actualización obligatoria de versión antes de recompilar:** antes de generar un nuevo APK/build tras cualquier corrección o cambio (no solo al publicar), incrementar siempre `versionCode` (+1) y `versionName` (parche `vX.Y.Z` para fixes o menor `vX.Y.0` para mejoras/features) en `app/build.gradle.kts` (o el config del motor) y en `game.json`, para no sobrescribir nunca el APK anterior con el mismo nombre.
- **Rendimiento:** priorizar `60 FPS` constantes en gama media; en 3D limitar *draw calls*, sombras dinámicas innecesarias y resolución excesiva de texturas.

---

## 3. Transición

Al completar los hitos y tener el juego compilando y jugable:
1. Actualizar `phases.desarrollo.status = "done"` en `game.json`.
2. Pasar a **`{{SKILL_PREFIX}}-qa`** para correr pruebas, revisar checklist, balancear y generar el APK/build debug.
