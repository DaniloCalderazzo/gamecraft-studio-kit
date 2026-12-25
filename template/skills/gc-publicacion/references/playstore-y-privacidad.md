# Plantillas de Publicación — `{{SKILL_PREFIX}}-publicacion`

---

## 1. Ficha Google Play (`release/PLAY_STORE_ES_EN.md`)

- **Nombre (máx. 30 car.):** `<Juego>{{GAME_SUFFIX}} — <Género corto>`
- **Descripción corta ES (máx. 80 car.):** `<Mecánica en 1 frase>. Minimalista, offline y sin publicidad.`
- **Descripción corta EN (máx. 80 car.):** `<Core mechanic in 1 line>. Minimalist, offline and zero ads.`
- **Estructura de descripción larga:**
  1. Qué hace especial al juego (en 2–3 líneas directas, sin exageraciones).
  2. Características principales (modos, estrellas, niveles/recompensas, temas, bilingüe ES/EN).
  3. Filosofía **{{BRAND_NAME}}**: cero anuncios, cero *pay-to-win*, hecho con IA, respetuoso de tu tiempo.
  4. Datos y privacidad claros (offline OK; ranking opcional).

### Guía rápida de Data Safety
- **¿Contiene anuncios?** → **No**.
- **¿Comparte datos con terceros para marketing/tracking?** → **No**.
- **¿Recopila datos?**
  - Si `firebase.enabled == false`: **No recopila datos**.
  - Si `firebase.enabled == true`: declarar únicamente identificador anónimo / nombre de jugador elegido y puntaje mensual en Firestore (`{{FIREBASE_PROJECT_ID}}`), con fin de **Funcionalidad de la app (ranking)**, cifrado en tránsito y sin venta de datos.

---

## 2. Plantilla de Política de Privacidad (`release/PRIVACY_POLICY.md`)

### Español
> **Política de Privacidad — `<Juego>{{GAME_SUFFIX}}` ({{BRAND_NAME}})**  
> Última actualización: `<YYYY-MM-DD>`
>
> `<Juego>{{GAME_SUFFIX}}` es un juego minimalista sin publicidad desarrollado bajo **{{BRAND_NAME}}**.
> - **Sin anuncios ni rastreadores:** no incluimos SDKs de publicidad, venta de datos ni analítica invasiva.
> - **Progreso local:** tus partidas, estadísticas, idioma y tema se guardan localmente en tu dispositivo.
> - **Ranking en línea (opcional):** si el juego incluye ranking mensual, utilizamos Google Firebase (autenticación anónima y Firestore) únicamente para guardar tu alias elegido y tu puntaje. No solicitamos correo, teléfono ni ubicación.
> - **Eliminación de datos:** puedes borrar tu progreso local desinstalando la app o limpiando sus datos. Para solicitar la eliminación de un puntaje del ranking, contáctanos en `{{CONTACT_EMAIL}}`.

### English
> **Privacy Policy — `<Juego>{{GAME_SUFFIX}}` ({{BRAND_NAME}})**  
> Last updated: `<YYYY-MM-DD>`
>
> `<Juego>{{GAME_SUFFIX}}` is a minimalist, ad-free game built by **{{BRAND_NAME}}**.
> - **No ads or trackers:** we do not include ad SDKs, data brokers, or invasive analytics.
> - **Local progress:** your saves, stats, language, and theme preferences stay on your device.
> - **Optional online leaderboard:** if the game features a monthly leaderboard, we use Google Firebase (anonymous auth and Firestore) solely to store your chosen nickname and score. We never ask for email, phone, or location.
> - **Data deletion:** clear app data or uninstall to erase local progress. To remove a leaderboard entry, email `{{CONTACT_EMAIL}}`.

---

## 3. Snippet para `{{WEB_CATALOG_REL}}`

```js
{
  id: "<juego>",
  name: "<Juego>{{GAME_SUFFIX}}",
  prefix: "<Juego>",
  suffix: "{{GAME_SUFFIX}}",
  genre: { es: "<Género ES>", en: "<Genre EN>" },
  status: "disponible", // "disponible" | "desarrollo" | "proximamente"
  statusLabel: { es: "Disponible", en: "Available" },
  version: { es: "v1.0.0", en: "v1.0.0" },
  session: "3–10 min",
  icon: "../family-icons/<juego>.svg",
  featured: false,
  shortDesc: { es: "...", en: "..." },
  fullDesc: { es: "...", en: "..." },
  features: { es: ["..."], en: ["..."] },
  controls: { es: "...", en: "..." },
  badges: {
    es: ["{{BADGE_1_ES}}", "{{BADGE_2_ES}}", "OFFLINE OK"],
    en: ["{{BADGE_1_EN}}", "{{BADGE_2_EN}}", "OFFLINE OK"]
  },
  ctaLabel: { es: "Descargar en Google Play", en: "Get it on Google Play" },
  ctaUrl: "{{PLAY_STORE_URL}}",
  note: { es: "Disponible en Android.", en: "Available on Android." }
}
```
