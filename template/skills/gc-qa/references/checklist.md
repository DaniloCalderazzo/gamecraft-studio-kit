# Checklist Unificado de QA — {{BRAND_NAME}} (`{{SKILL_PREFIX}}-qa`)

Usar antes de aprobar la **Puerta 3 (`gate3_qa_release`)** y pasar a `{{SKILL_PREFIX}}-publicacion`.

---

## 1. Puertas previas y trazabilidad
- [ ] `game.json` actualizado con `versionName`, `versionCode`, `engine`, `theme` y `firebase`.
- [ ] Puerta 1 (Concepto y Motor) y Puerta 2 (GDD, Paleta/Temas y UI) aprobadas.

## 2. Marca, color e idioma
- [ ] `{{BRAND_NAME}}` y `<Juego>{{GAME_SUFFIX}}` escritos en CamelCase en toda la app y metadata.
- [ ] Badges `{{BADGE_1_ES}}` / `{{BADGE_1_EN}}` y `{{BADGE_2_ES}}` / `{{BADGE_2_EN}}` visibles en Splash, Menú y Acerca de.
- [ ] Ícono adaptativo `*{{GAME_SUFFIX}}` limpio y fiel a la grilla `64×64`.
- [ ] Modo **Oscuro** y modo **Claro** funcionando correctamente.
- [ ] **Acentos extendidos y temas extra** (si fueron aprobados) con buen contraste AA y sin romper la legibilidad.
- [ ] Bilingüe **ES / EN** completo desde Ajustes, sin textos truncados ni strings hardcodeados.

## 3. Pantallas obligatorias
- [ ] Splash
- [ ] Menú Principal con barra inferior centrada (`Estadísticas`, `Ranking`, `Ajustes`)
- [ ] Partida + overlays de `Pausa`, `Victoria`, `Derrota / Sin movimientos` y `Subida de nivel`
- [ ] Estadísticas (XP, nivel, racha, mejores tiempos/puntajes)
- [ ] Ranking mensual (Firebase Firestore o marcado `enabled: false` si no aplica)
- [ ] Ajustes (perfil, idioma, tema, sonido, háptica, ayudas, temas extra si aplica)
- [ ] **Calificar y Donar** (accesible desde Ajustes, Acerca de y Victoria)
- [ ] **Acerca de {{BRAND_NAME}}** (versión, badges y botón Donar)

## 4. Progresión, jugabilidad y offline
- [ ] Sistema de **1–3 estrellas** por partida ganada.
- [ ] Niveles por XP que otorgan recompensas consumibles (con stock inicial y aviso en `0`).
- [ ] Guardado automático de partida en curso y restauración correcta al reabrir.
- [ ] Funciona **100% offline** (sin errores bloqueantes si no hay conexión a Firebase).
- [ ] En juegos de acción / **3D**: FPS estables, cámara/controles cómodos, colisiones/hitboxes justas y pausa correcta al pasar a segundo plano.

## 5. Técnico, Firebase y Build
- [ ] `BrandLinks` con constantes centralizadas (sin links rotos ni duplicados).
- [ ] App `{{PACKAGE_BASE}}.<juego>` registrada en Firebase `{{FIREBASE_PROJECT_ID}}` + `google-services.json` (gitignored).
- [ ] Colecciones Firestore prefijadas (`<juego>_monthly_leaderboard`, `<juego>_profiles`).
- [ ] Cero publicidad, cero trackers de terceros y cero permisos innecesarios en `AndroidManifest.xml`.
- [ ] Tests unitarios en verde.
- [ ] Build debug generado con formato `<AppName>-v<versionName>-debug.apk` y probado en dispositivo/emulador.
