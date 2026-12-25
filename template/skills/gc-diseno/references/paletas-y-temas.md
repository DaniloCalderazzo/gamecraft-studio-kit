# Guía de Paletas Extendidas y Temas de Color — {{BRAND_NAME}}

{{BRAND_NAME}} **no tiene por qué ser solo gris + ámbar**. Mantenemos la sobriedad, el minimalismo y el soporte `Dark` + `Light` como columna vertebral, pero cada juego puede sumar color con criterio.

---

## 1. Tres niveles de libertad cromática

| Nivel | Descripción | Cuándo usarlo |
| --- | --- | --- |
| **Nivel 1 — Clásico Craft** | Dark (`{{BG_DARK}}`) + Light (`{{BG_LIGHT}}`) con acento **Ámbar `{{ACCENT_DARK}}`** (`{{ACCENT_LIGHT}}` en claro). | Juegos de lógica pura o estética zen (ej. Sudoku, deducción). |
| **Nivel 2 — Acentos extendidos** | UI de sistema sobria (Craft) + **paleta semántica** para el tablero, fichas, combos, peligros, física o mundo 3D. | Juegos donde el color ayuda a leer rápido el estado (ej. BlockCraft, match, acción 2D/3D). |
| **Nivel 3 — Temas extra seleccionables** | Además de Dark/Light, el usuario puede elegir un **tema completo** en Ajustes (o desbloquearlo con estrellas/niveles). | Juegos con alta rejugabilidad donde la personalización suma valor sin ads ni tienda. |

---

## 2. Ideas de temas extra compatibles con {{BRAND_NAME}}

Cada tema mantiene la misma estructura de superficies limpias (sin gradientes cargados ni neón estridente) y solo reemplaza el **acento principal** y tonos sutiles de realce:

| Tema | Acento Oscuro | Acento Claro | Sensación |
| --- | --- | --- | --- |
| **Ámbar Craft** (default) | `{{ACCENT_DARK}}` | `{{ACCENT_LIGHT}}` | Artesanal, cálido, identidad principal |
| **Esmeralda** | `#10B981` | `#059669` | Precisión, naturaleza, calma |
| **Cobalto** | `#3B82F6` | `#2563EB` | Técnico, limpio, alto foco |
| **Terracota** | `#F97316` | `#EA580C` | Táctil, madera/arcilla, retro moderno |
| **Rosa Grafito** | `#F43F5E` | `#E11D48` | Ritmo, arcade, energía medida |
| **Blueprint** | `#38BDF8` sobre `#0B1220` | `#0284C7` sobre `#F0F6FC` | Plano técnico / ingeniería |
| **Alto Contraste** | `#FFFFFF` / `#FACC15` sobre `#000000` | `#000000` / `#B45309` sobre `#FFFFFF` | Accesibilidad máxima |

---

## 3. Reglas mínimas de calidad

- **Legibilidad primero:** verificar que el texto sobre botones de acento tenga contraste claro (oscuro `{{BG_DARK}}` sobre ámbar/esmeralda claro, o blanco `#FFFFFF` sobre cobalto/terracota profundo).
- **Color + forma/icono:** nunca comunicar un estado crítico (bloqueado, error, peligro) *solo* por color — acompañar con icono, opacidad o borde distinto para accesibilidad.
- **Consistencia de badges:** los badges `{{BADGE_1_ES}}` y `{{BADGE_2_ES}}` deben seguir siendo discretos y legibles en todos los temas.
