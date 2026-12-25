---
name: {{SKILL_PREFIX}}-qa
description: >-
  Auditoría técnica, funcional, de marca y de balance antes de publicar un juego {{BRAND_NAME}}:
  ejecuta tests unitarios, verifica el build debug (APK), revisa el checklist completo (ES/EN,
  dark/light y temas extra, badges, pantallas obligatorias, contraste, Firebase, rendimiento
  2D/3D) y cierra la Puerta Humana 3 (gate3_qa_release).
---

# `{{SKILL_PREFIX}}-qa` — Pruebas, Balance y Control de Calidad

Esta skill verifica que el juego cumpla el estándar de calidad **{{BRAND_NAME}}** antes de generar el release firmado y enviarlo a Google Play.

---

## 1. Validación técnica obligatoria

1. **Tests automatizados de lógica:**
   - **Kotlin/Compose:** ejecutar `testDebugUnitTest` (lógica del core, generador/anti-frustración, estrellas `1–3`, XP y recompensas).
   - **Godot 4:** ejecutar suite headless / GUT de lógica y persistencia (si aplica) y validar que no haya errores en consola.
   - **Unity:** ejecutar EditMode/PlayMode tests clave de lógica.
2. **Build debug reproducible (con versión incrementada):**
   - Confirmar primero que `versionCode` y `versionName` se incrementaron respecto al build anterior (no sobrescribir el mismo APK con cambios nuevos).
   - **Kotlin/Compose:** ejecutar `assembleDebug` con JDK 17 (Android Studio JBR) y confirmar que existe `<AppName>-v<versionName>-debug.apk` en `app/build/outputs/apk/debug/`.
   - **Godot 4 / Unity:** generar build debug Android e instalarlo/verificar tamaño de paquete y arranque.

---

## 2. Auditoría de marca, UX y balance

Recorrer el checklist unificado en [references/checklist.md](./references/checklist.md), verificando:
- **Marca y estética:** CamelCase, badges `{{BADGE_1_ES}}`/`{{BADGE_2_ES}}`, ícono `*{{GAME_SUFFIX}}`, **Dark + Light** y cualquier **tema de color extra aprobado**, contraste legible.
- **Idiomas:** revisar que `ES` y `EN` no tengan textos mezclados, claves faltantes ni botones cortados.
- **Pantallas obligatorias:** todas presentes y accesibles, incluyendo **Calificar y Donar** y **Acerca de {{BRAND_NAME}}**.
- **Progresión y balance:** curva de dificultad justa, detección correcta de *Game Over*, estrellas alcanzables pero con reto, guardado automático al salir/minimizar y comportamiento correcto sin internet.
- **Calidad 3D / acción (si aplica):** FPS estables, cámara cómoda, hitboxes justas, sin *memory leaks* ni sobrecalentamiento evidente.

---

## 3. Reporte de QA y Puerta Humana 3 (`gate3_qa_release`)

1. Generar o actualizar un resumen claro de resultados (qué pasó, qué falló, tamaño del APK y posibles riesgos) en `<juego>/06_QA_REPORTE.md`.
2. Corregir bloqueantes antes de avanzar (iterar con `{{SKILL_PREFIX}}-desarrollo` si hace falta).
3. Presentar el reporte + ruta clicable del APK debug al usuario para que pruebe en su teléfono.
4. **Detenerse y esperar aprobación explícita.** Al aprobar, marcar `gates.gate3_qa_release.approved = true` y `phases.qa.status = "done"` en `game.json`.
5. Siguiente paso: **`{{SKILL_PREFIX}}-publicacion`**.
