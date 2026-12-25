# Núcleo de Marca {{BRAND_NAME}} — Qué es fijo y qué es flexible

Referencia oficial completa: `{{MANUAL_PATH}}`.

---

## 1. Elementos inamovibles (siempre obligatorios)

- **Escritura oficial:** siempre CamelCase (`{{BRAND_NAME}}`, `<Juego>{{GAME_SUFFIX}}`).
- **Package ID:** `{{PACKAGE_BASE}}.<nombre_en_minusculas>` (sin espacios ni guiones).
- **Cero fricción comercial:** sin anuncios, sin pop-ups, sin *pay-to-win*, sin trackers intrusivos.
- **Badges de confianza:** `{{BADGE_1_ES}}` y `{{BADGE_2_ES}}` (en inglés: `{{BADGE_1_EN}}` y `{{BADGE_2_EN}}`), uppercase en `{{FONT_MONO}}` (o monoespaciada fallback).
- **Bilingüe desde el día 1:** soporte **Español (`ES`)** e **Inglés (`EN`)** con selector en Ajustes.
- **Modo oscuro + modo claro:** soporte base dark-mode-first con switch a tema claro.
- **Tipografías base:** `{{FONT_DISPLAY}}` (display), `{{FONT_UI}}` (UI, fallback `SansSerif`), `{{FONT_MONO}}` (timers, meta, badges, fallback `Monospace`).
- **Ícono `*{{GAME_SUFFIX}}`:** grilla `64×64`, fondo squircle `{{PANEL_DARK}}`, borde `#262A33`, trazo `#F4F4F5` y un acento focal principal (por defecto `{{ACCENT_DARK}}`, o el acento aprobado para ese juego).
- **Transparencia:** pantallas **Calificar y Donar** y **Acerca de {{BRAND_NAME}}** accesibles en todo juego publicado.

---

## 2. Base visual clásica (punto de partida por defecto)

| Token | Tema Oscuro | Tema Claro | Uso |
| --- | --- | --- | --- |
| Fondo | `{{BG_DARK}}` | `{{BG_LIGHT}}` | Lienzo principal |
| Panel | `{{PANEL_DARK}}` | `#FFFFFF` | Tarjetas y contenedores |
| Surface | `#1A1D23` | `#F4F4F5` | Inputs, badges, botones secundarios |
| Borde | `#262A33` | `#D4D4D8` | Líneas divisorias `1px` |
| Texto principal | `#F4F4F5` | `#111318` | Títulos y lectura principal |
| Texto muted | `#A1A1AA` | `#52525B` | Descripciones y meta |
| Acento Craft clásico | `{{ACCENT_DARK}}` | `{{ACCENT_LIGHT}}` | Foco, CTAs y pieza destacada |

---

## 3. Elementos flexibles (preguntar al usuario en `{{SKILL_PREFIX}}-diseno` / Puerta 2)

1. **Acentos extendidos de juego:** colores semánticos adicionales para mecánicas (ej. estados de éxito/error, tipos de piezas, rarezas, combos, materiales e iluminación en entornos 3D).
2. **Temas de color extra opcionales:** además de Dark/Light clásico, un juego puede incluir temas seleccionables (ej. *Esmeralda*, *Cobalto*, *Terracota*, *Alto Contraste*, *Blueprint* o temas desbloqueables).
3. **Paleta del mundo 2D/3D:** en juegos en Godot 4 / Unity o con estética estilizada, la escena de juego puede usar una paleta propia rica, manteniendo la **UI de sistema** (menús, HUD, modales, badges) limpia, minimalista y fiel a la identidad {{BRAND_NAME}}.
4. **Regla de contraste:** cualquier combinación adicional aprobada debe mantener lectura clara entre elementos activos/interactivos y bloqueados (idealmente contraste AA en textos y botones).
