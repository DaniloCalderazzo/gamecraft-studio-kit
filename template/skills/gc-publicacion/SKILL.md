---
name: {{SKILL_PREFIX}}-publicacion
description: >-
  Prepara y empaqueta un juego {{BRAND_NAME}} aprobado en QA para su lanzamiento real:
  firma de AAB y APK release, changelog y versionado, ficha de Google Play Store ES/EN
  (descripción, keywords, Data Safety sin ads), guía de assets gráficos, plantilla de
  Política de Privacidad, checklist de Play Console (incl. closed testing 14 días) y
  actualización del catálogo web en {{WEB_CATALOG_REL}}.
---

# `{{SKILL_PREFIX}}-publicacion` — Empaquetado Release, Play Store y Web {{BRAND_NAME}}

**Precondición obligatoria:** verificar en `<juego>/game.json` que `gates.gate3_qa_release.approved == true`.

---

## 1. Entregables de publicación

Generar y validar dentro de `<juego>/release/` (sin subir keystores ni contraseñas a git):

1. **Binarios firmados (AAB + APK release):**
   - Incrementar/confirmar `versionCode` y `versionName` antes de compilar.
   - **Kotlin/Compose:** verificar `keystore.properties` (gitignored) y ejecutar `bundleRelease assembleRelease` con JDK 17 (Android Studio JBR). Confirmar `<AppName>-v<versionName>-release.apk` y `.aab`.
   - **Godot 4 / Unity:** exportar `.aab` (para Google Play) y `.apk` (para distribución directa/pruebas) firmados con la misma clave de upload.
   - Registrar el release en `game.json` (`releases[]`) con versión, fecha y resumen de cambios.
2. **Ficha de Google Play Store (`release/PLAY_STORE_ES_EN.md`):**
   - Título (≤ 30 caracteres), descripción corta (≤ 80), descripción larga (≤ 4000) y keywords/tags en **ES** y **EN**.
   - Notas de versión (`release notes`) cortas en ES/EN.
   - Respuestas sugeridas para **Data Safety** (sin anuncios, sin venta de datos, qué datos opcionales guarda Firebase si está activo).
   - Clasificación de contenido (generalmente PEGI 3 / Everyone).
   - Usar plantillas en [references/playstore-y-privacidad.md](./references/playstore-y-privacidad.md).
3. **Checklist de assets gráficos:**
   - Ícono Play Store `512×512` PNG (sin transparencia).
   - Feature Graphic `1024×500` PNG (estética limpia {{BRAND_NAME}} + badges).
   - `4–8` screenshots `1080×1920` (o landscape si el juego es horizontal) en ES/EN.
4. **Política de Privacidad (`release/PRIVACY_POLICY.md`):**
   - Plantilla bilingüe ES/EN lista para publicar en GitHub Pages / sitio de {{BRAND_NAME}}.
   - Recordar pegar la URL real en `BrandLinks` y en `game.json` (`store.privacyPolicyUrl`).
5. **Checklist de Play Console:**
   - Cuenta y verificación de identidad.
   - Pista de *Closed Testing* (14 días continuos con el mínimo de testers exigido por Google si es cuenta personal nueva).
   - Links de `PLAY_STORE_URL` y `DONATE_URL` actualizados en la app cuando estén activos.
6. **Actualización del catálogo web {{BRAND_NAME}}:**
   - Preparar o actualizar la entrada del juego en `{{WEB_CATALOG_PATH}}` (con `status: "disponible"` o `"desarrollo"`, ícono, descripción ES/EN, badges y link real de Play Store).
   - Marcar `store.listedOnWebsite = true` en `game.json` una vez aplicada.

---

## 2. Transición

Al confirmar el lanzamiento o envío a revisión:
1. Actualizar `phases.publicacion.status = "done"` y `store.*` en `game.json`.
2. Pasar a **`{{SKILL_PREFIX}}-postlanzamiento`** para registrar métricas, feedback y planificar `v1.x`.
