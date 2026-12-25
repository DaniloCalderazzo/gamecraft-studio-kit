# Matriz de Motores — {{BRAND_NAME}} Android (2D y 3D)

| Criterio | **Kotlin + Jetpack Compose** | **Godot 4** (GDScript / C#) | **Unity** (Opcional) |
| --- | --- | --- | --- |
| **Mejor uso** | Puzzles, tableros, cartas, lógica, *idle* y UI minimalista | 2D con física/acción/cámara y **3D ligero o estilizado** | 3D complejo, iluminación/shaders pesados o assets específicos |
| **Ejemplos típicos** | Sudoku, Mahjong, BlockBlast, Word/Trivia | Runner 3D low-poly, physics puzzle, plataformas, twin-stick | Simulador 3D detallado, mundo abierto, física vehicular compleja |
| **Tamaño base APK** | Muy liviano (~10–25 MB) | Liviano (~25–50 MB) | Más pesado (~40–100+ MB) |
| **Edición con IA** | Excelente (código declarativo puro) | Muy buena (archivos `.tscn`/`.gd` en texto legible) | Media (escenas complejas y mucha dependencia del editor GUI) |
| **UI nativa Dark/Light y ES/EN** | Excelente (Material 3 + Compose) | Buena (Control nodes + Translation CSV) | Buena (UI Toolkit / Canvas) |
| **Física y 3D** | Limitada (solo animaciones 2D/Canvas o extras) | Muy buena (Jolt/GodotPhysics3D, GLES3/Mobile renderer) | Excelente |
| **Firebase (`{{FIREBASE_PROJECT_ID}}`)** | Nativo (`firebase-auth-ktx`, `firebase-firestore-ktx`) | Plugin comunitario o **REST API + Auth anónima** | Firebase Unity SDK oficial |
| **Build Android** | Gradle + JDK 17 (ya instalado en Android Studio JBR) | Export Templates + Android SDK/JDK 17 | Unity Build Support (NDK/SDK/Gradle propios) |
| **Costo / Licencia** | 100% libre | 100% libre (MIT, sin regalías) | Freemium (revisar umbrales vigentes) |

---

## Regla rápida de decisión

1. ¿El juego se resuelve en una **grilla/tablero 2D** con gestos simples (`tap`, `drag & drop`) y transiciones suaves? → **Kotlin + Jetpack Compose**.
2. ¿Necesita **física continua, cámara que se mueve, sprites/partículas densas o entorno 3D estilizado**? → **Godot 4**.
3. ¿Exige **capacidades 3D avanzadas** o librerías que solo existen maduras en Unity? → **Unity**.

Si hay duda entre dos opciones (ej. un puzzle 2D con física liviana), priorizar **simplicidad de build, menor peso de APK y facilidad de mantenimiento con IA**.
