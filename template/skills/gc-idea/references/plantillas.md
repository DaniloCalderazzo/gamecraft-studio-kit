# Plantillas de salida — `{{SKILL_PREFIX}}-idea`

Todos los archivos se guardan dentro de `{{WORKSPACE_DIR}}\<juego>\`.

---

## Modo A: Juego de referencia

### `01_ANALISIS_GENERAL.md`
1. **Ficha técnica y concepto** (género, dimensión 2D/3D, inspiración, duración de sesión, offline, público).
2. **Reglas y jugabilidad principal** (espacio de juego, controles, condiciones de avance y *Game Over*, detalles clave de UX móvil).
3. **Sistema de puntuación y combos** (tabla de puntos base, multiplicadores, rachas y bonos especiales).
4. **Modos de juego y funcionalidades** (clásico, campaña, diario, temas, ayudas/*power-ups*, audio/háptica/animaciones).
5. **Puntos débiles detectados (oportunidad {{BRAND_NAME}})** (anuncios, *dark patterns*, RNG injusto y cómo lo resuelve nuestra versión sin publicidad).

### `02_CATALOGO_<ELEMENTOS>.md`
1. **Categorías y tabla de elementos** (nombre, dimensiones/atributos, frecuencia recomendada y rol táctico).
2. **Estructuras de datos sugeridas** (agnósticas del motor: JSON/data class/Resource).
3. **Reglas de generación justa (anti-frustración)** (garantía de solubilidad/jugabilidad, enfriamiento de elementos letales y detección exacta de fin de partida).

---

## Modo B: Idea suelta / original

### `01_CONCEPTO_JUEGO.md`
1. **One-liner y fantasía del jugador** (en 1–2 frases).
2. **Género, dimensión (2D/3D) y referentes cercanos** (qué toma de cada uno y qué evita).
3. **Duración de sesión y contexto de uso** (partidas de 2 min, 10 min, pausas cortas, offline).
4. **Diferenciador {{BRAND_NAME}}** (qué se gana al quitar anuncios, temporizadores depredadores y ruido visual).
5. **Alcance MVP v1.0 vs. Backlog v1.x** (lista concreta y priorizada).

### `02_MECANICAS_CORE.md`
1. **Core loop** (acción → respuesta/*juice* → recompensa → decisión siguiente).
2. **Controles y ergonomía táctil** (una mano vs. dos manos, *drag & drop*, tap, joystick virtual o cámara 3D).
3. **Condiciones de victoria, derrota y riesgo/recompensa**.
4. **Riesgos técnicos** (física, cámara, rendimiento móvil, IA de enemigos o generación procedural).

---

## Común a ambos modos: `03_PROPUESTA_{{BRAND_UPPER}}.md`
1. **Identidad preliminar** (`<Juego>{{GAME_SUFFIX}}`, `{{PACKAGE_BASE}}.<juego>`, idiomas `ES`/`EN`, badges `{{BADGE_1_ES}}` y `{{BADGE_2_ES}}`).
2. **Sugerencia preliminar de motor** (pendiente de validar en `{{SKILL_PREFIX}}-arquitectura`).
3. **Mecánicas {{BRAND_NAME}}** (modos, **1–3 estrellas**, niveles por XP, recompensas consumibles alternadas).
4. **Hipótesis visual y de color** (¿basta Dark/Light clásico con `{{ACCENT_DARK}}` o conviene paleta extendida / temas de color extra? A confirmar en `{{SKILL_PREFIX}}-diseno`).
5. **Checklist de pantallas obligatorias** (adaptadas al género).
6. **Colecciones Firebase sugeridas** (`<juego>_profiles`, `<juego>_monthly_leaderboard` en `{{FIREBASE_PROJECT_ID}}`, o nota si no aplica ranking).
7. **Próximo paso:** ejecutar `{{SKILL_PREFIX}}-arquitectura` para cerrar la **Puerta 1**.
