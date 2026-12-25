# GameCraft Studio Kit

> **Plantilla + instalador interactivo para crear tu propio estudio de juegos Android con IA** (basado en la suite modular `gc-*` de GameCraft).

Cualquiera puede clonar este repositorio, correr el instalador y responder unas preguntas para generar su propio workspace **100% personalizado** con marca, colores, tipografías, idiomas, prefijo de skills, Firebase opcional, enlaces y manual de marca.

---

## ¿Qué incluye?

- **Suite de 8 skills modulares** (`<prefijo>-*`) diseñadas para agentes de IA (Antigravity y compatibles con `.agents/skills/`):

| Fase | Skill | Propósito | Puerta Humana |
| --- | --- | --- | --- |
| 0 | `<prefijo>-studio` | Orquestador maestro, `game.json`, núcleo de marca y enrutamiento | — |
| 1 | `<prefijo>-idea` | De una idea suelta o juego de referencia a propuesta concreta | — |
| 2 | `<prefijo>-arquitectura` | Matriz de motor (**Kotlin + Compose**, **Godot 4**, **Unity**) y arquitectura | **Puerta 1** |
| 3 | `<prefijo>-diseno` | GDD ligero, progresión, **paleta/temas de color** y mockups UI | **Puerta 2** |
| 4 | `<prefijo>-desarrollo` | Implementación por hitos, audio/háptica/*juice*, i18n y Firebase opcional | — |
| 5 | `<prefijo>-qa` | Tests unitarios, checklist de marca/UX, balance y build debug | **Puerta 3** |
| 6 | `<prefijo>-publicacion` | AAB/APK release, ficha Play Store, privacidad y catálogo web | — |
| 7 | `<prefijo>-postlanzamiento` | Métricas, feedback, parches `v1.0.x` y roadmap `v1.x` | — |

- **Instalador interactivo sin dependencias externas:**
  - `setup.ps1` / `setup.bat` — Windows (PowerShell nativo).
  - `setup.py` — Multiplataforma (Windows, macOS y Linux con Python 3).
- **Generación automática de archivos de marca:**
  - `brand/MANUAL_DE_MARCA.md`
  - `brand/brand-tokens.json`
  - `studio.config.json` (para re-ejecutar o ajustar más adelante)
- **`.gitignore` blindado** para Android / Godot / Unity (evita subir `google-services.json`, keystores o contraseñas).

---

## Qué personaliza el instalador

El asistente pregunta paso a paso:

1. **Identidad:** nombre de tu estudio, sufijo para juegos (ej. `Craft`, `Lab`, `Studio` o vacío), prefijo de skills (`gc`, `pf`, etc.), eslogan ES/EN y `packageId` base (`com.tu-estudio`).
2. **Idiomas y badges:** idiomas soportados (por defecto `es, en`) y badges de confianza (por defecto `SIN PUBLICIDAD` / `HECHO CON IA`).
3. **Paleta y tipografías:** 6 presets listos (*Ámbar Craft*, *Esmeralda*, *Cobalto*, *Terracota*, *Rosa Grafito*, *Blueprint*) o **colores hex personalizados**, además de fuentes *Display*, *UI* y *Mono*.
4. **Firebase (opcional):** si vas a usar ranking mensual en línea, pide tu `projectId` y `projectNumber` (nunca guarda claves ni `google-services.json`).
5. **Enlaces y contacto (opcionales):** email de contacto (para Política de Privacidad), URL de donaciones y URL de desarrollador en Google Play.
6. **Destino:** carpeta donde instalar `.agents/skills/`, `brand/`, `.gitignore` y opción de ejecutar `git init`.

---

## Cómo usarlo

### Opción A — Windows (doble clic o PowerShell)
```powershell
git clone https://github.com/DaniloCalderazzo/gamecraft-studio-kit.git
cd gamecraft-studio-kit
.\setup.ps1
```
También puedes hacer doble clic en **`setup.bat`**.

### Opción B — Windows / macOS / Linux (Python 3)
```bash
git clone https://github.com/DaniloCalderazzo/gamecraft-studio-kit.git
cd gamecraft-studio-kit
python3 setup.py
```

### Opción C — Modo automático con archivo de configuración
Copia `studio.config.example.json` a `mi-estudio.json`, edítalo y corre:
```bash
# Python
python3 setup.py --config mi-estudio.json

# PowerShell
.\setup.ps1 -ConfigPath .\mi-estudio.json
```

---

## Estructura del repositorio

```text
gamecraft-studio-kit/
├── setup.ps1                    # Instalador interactivo PowerShell (Windows)
├── setup.bat                    # Lanzador rápido con doble clic (Windows)
├── setup.py                     # Instalador interactivo Python 3 (multiplataforma)
├── studio.config.example.json   # Ejemplo para instalación no interactiva
├── template/
│   └── skills/                  # Plantillas limpias de las 8 skills (16 archivos)
├── .gitignore                   # Protección contra secretos y binarios de build
├── LICENSE                      # Licencia MIT
└── README.md
```

---

## Primeros pasos después de instalar

1. Abre la carpeta destino generada en tu agente de IA (por ejemplo, **Antigravity**).
2. Activa la skill `<prefijo>-studio` y cuéntale tu idea de juego (o un juego de referencia).
3. El flujo respeta **3 Puertas Humanas obligatorias** (concepto/motor, diseño/paleta/UI y QA/release) antes de avanzar a la siguiente etapa.

---

## Seguridad

Este kit **no incluye** keystores, credenciales ni proyectos privados de Firebase.
Nunca subas a un repositorio público:
- `google-services.json`
- `keystore.properties`
- `*.jks` / `*.keystore`
- Archivos `.env` con claves privadas

---

## Licencia

Distribuido bajo licencia [MIT](LICENSE).
