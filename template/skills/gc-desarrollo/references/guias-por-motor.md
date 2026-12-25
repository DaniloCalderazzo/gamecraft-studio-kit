# Guías Técnicas por Motor — `{{SKILL_PREFIX}}-desarrollo`

---

## 1. Kotlin + Jetpack Compose (2D UI / Puzzles / Tablero)

- **Stack estándar {{BRAND_NAME}}:** Kotlin + Jetpack Compose + Material 3, `compileSdk 34`, `minSdk 24`, `targetSdk 34`, JDK 17 (Android Studio JBR en `C:\Program Files\Android\Android Studio\jbr`).
- **Ejemplos de proyectos ideales para este stack:**
  - Puzzle numérico (ej. `sudoku/` — bilingüe ES/EN, About/Rate, Firebase, keystore release)
  - Juego de tablero/parejas (ej. `mahjong/` — dark-mode-first, tableros progresivos, estrellas y recompensas)
  - Puzzle `8×8` (ej. `blockpuzzle/` — *drag & drop*, combos y ranking opcional)
- **Nomenclatura automática en `app/build.gradle.kts`:**
  ```kotlin
  applicationVariants.all {
      val variant = this
      variant.outputs.all {
          val output = this as com.android.build.gradle.internal.api.BaseVariantOutputImpl
          output.outputFileName = "<AppName>-v${variant.versionName}-${variant.buildType.name}.apk"
      }
  }
  ```
- **Firebase condicional:** activar `com.google.gms.google-services` solo si existe `app/google-services.json`, para que cualquiera pueda compilar offline.
- **Compilación por línea de comandos (PowerShell):**
  ```powershell
  $env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
  # Usar gradlew.bat si existe o el gradle-8.2 cacheado en ~/.gradle/wrapper/dists/
  ```
- **Estructura recomendada:** `ui/` (pantallas, componentes, `theme/`), `logic/` (estado puro y generador sin dependencia de Android), `data/` (DataStore/SharedPreferences + Firebase), `i18n/` (`AppLanguage`, `AppStrings`, `BrandLinks`).

---

## 2. Godot 4 (2D Acción/Física y 3D Ligero/Estilizado)

- **Renderer recomendado en Android:** `Mobile` (Vulkan) o `Compatibility` (GLES3) para máxima compatibilidad en teléfonos de gama media/baja.
- **Estructura de carpetas recomendada:**
  - `res://scenes/` (`ui/`, `gameplay/`, `levels/`, `overlays/`)
  - `res://scripts/` (`core/`, `autoload/`, `services/`)
  - `res://resources/` (`themes/` con Dark/Light + temas extra, `data/`)
  - `res://assets/` (`audio/`, `fonts/`, `icons/`, `models/`, `textures/`)
  - `res://translations/` (`strings.csv` con columnas `keys,es,en`)
- **Autoloads clave:** `GameState.gd` (progresión/guardado en `user://save.json`), `ThemeManager.gd` (Dark/Light + temas extra), `AudioManager.gd`, `FirebaseClient.gd` (REST API con Auth anónima + Firestore, o plugin Android).
- **Exportación Android:**
  - Package name: `{{PACKAGE_BASE}}.<juego>`.
  - `version/code` y `version/name` sincronizados con `game.json`.
  - Habilitar `AAB` para Google Play y `APK` para pruebas locales.
  - Excluir `export_presets.cfg` con contraseñas o usar variables de entorno para el keystore.
- **Tests:** pruebas de lógica con GUT (Godot Unit Test) o scripts headless (`godot --headless --script res://tests/...`).

---

## 3. Unity (Opcional — 3D Complejo)

- Usar solo si la matriz de `{{SKILL_PREFIX}}-arquitectura` lo justificó.
- **Lineamientos base:** URP (Universal Render Pipeline) configurado para móvil, IL2CPP + ARM64, `Application Identifier = {{PACKAGE_BASE}}.<juego>`, Localization Package (ES/EN), Firebase Unity SDK oficial y guardado local JSON versionado.
- Mantener la UI de sistema (`Splash`, `Menú`, `Ajustes`, `Calificar y Donar`, `Acerca de`) minimalista y fiel al núcleo {{BRAND_NAME}}.
