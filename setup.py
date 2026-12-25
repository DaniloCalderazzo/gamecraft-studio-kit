#!/usr/bin/env python3
"""
Instalador interactivo multiplataforma (Windows / macOS / Linux)
para personalizar e instalar la suite de skills de tu estudio de juegos Android.
Sin dependencias externas (solo librería estándar de Python 3).
"""

from __future__ import annotations

import argparse
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

PRESETS = {
    "1": {
        "name": "Ámbar Craft (clásico)",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#F59E0B",
        "accentLight": "#D97706",
    },
    "2": {
        "name": "Esmeralda",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#10B981",
        "accentLight": "#059669",
    },
    "3": {
        "name": "Cobalto",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#3B82F6",
        "accentLight": "#2563EB",
    },
    "4": {
        "name": "Terracota",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#F97316",
        "accentLight": "#EA580C",
    },
    "5": {
        "name": "Rosa Grafito",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#F43F5E",
        "accentLight": "#E11D48",
    },
    "6": {
        "name": "Blueprint",
        "bgDark": "#0B1220",
        "panelDark": "#111A2E",
        "bgLight": "#F0F6FC",
        "accentDark": "#38BDF8",
        "accentLight": "#0284C7",
    },
    "7": {
        "name": "Personalizada",
        "bgDark": "#0E1014",
        "panelDark": "#14161A",
        "bgLight": "#F7F7F8",
        "accentDark": "#F59E0B",
        "accentLight": "#D97706",
    },
}


def ask(prompt: str, default: str = "") -> str:
    suffix = f" [{default}]" if default else ""
    val = input(f"{prompt}{suffix}: ").strip()
    return val if val else default


def ask_yes_no(prompt: str, default: bool = True) -> bool:
    hint = "S/n" if default else "s/N"
    val = input(f"{prompt} [{hint}]: ").strip().lower()
    if not val:
        return default
    return val in {"s", "si", "sí", "y", "yes"}


def to_slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", text.lower()).strip("-")


def to_pkg_slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]", "", text.lower())


def interactive_config(script_dir: Path) -> dict:
    print()
    print("=" * 62)
    print("   INSTALADOR INTERACTIVO — GAME STUDIO AI KIT")
    print("   Personaliza tu suite de skills para crear juegos Android")
    print("=" * 62)
    print()

    print("1) Identidad de tu estudio")
    brand_name = ask("Nombre de tu estudio o marca", "MiEstudio")
    brand_slug = to_slug(brand_name) or "mi-estudio"
    game_suffix = ask(
        "Sufijo para tus juegos (ej. Craft, Lab, Studio — deja vacío para ninguno)",
        "Craft",
    )
    raw_prefix = ask("Prefijo para los comandos/skills (ej. gc, pf, ms)", "gc")
    skill_prefix = re.sub(r"[^a-z0-9]", "", raw_prefix.lower()) or "gc"
    tagline_es = ask(
        "Eslogan en español", "Juegos minimalistas. Sin publicidad. Hechos con IA."
    )
    tagline_en = ask("Eslogan en inglés", "Minimalist games. Zero ads. Made with AI.")
    package_base = ask("Package ID base de Android", f"com.{to_pkg_slug(brand_name)}")

    print("\n2) Idiomas y badges")
    langs_raw = ask("Idiomas soportados (separados por coma)", "es, en")
    languages = [x.strip().lower() for x in langs_raw.split(",") if x.strip()] or [
        "es",
        "en",
    ]
    badge1_es = ask("Badge 1 (ES, mayúsculas)", "SIN PUBLICIDAD")
    badge2_es = ask("Badge 2 (ES, mayúsculas)", "HECHO CON IA")
    badge1_en = ask("Badge 1 (EN, mayúsculas)", "ZERO ADS")
    badge2_en = ask("Badge 2 (EN, mayúsculas)", "MADE WITH AI")

    print("\n3) Paleta visual y tipografías")
    for k, p in PRESETS.items():
        print(f"   {k}) {p['name']}  (Dark: {p['bgDark']}, Acento: {p['accentDark']})")
    choice = ask("Elige un preset de color (1-7)", "1")
    preset = PRESETS.get(choice, PRESETS["1"])
    bg_dark = preset["bgDark"]
    panel_dark = preset["panelDark"]
    bg_light = preset["bgLight"]
    accent_dark = preset["accentDark"]
    accent_light = preset["accentLight"]

    if choice == "7":
        bg_dark = ask("Color fondo oscuro (hex)", bg_dark)
        panel_dark = ask("Color panel oscuro (hex)", panel_dark)
        bg_light = ask("Color fondo claro (hex)", bg_light)
        accent_dark = ask("Color acento en modo oscuro (hex)", accent_dark)
        accent_light = ask("Color acento en modo claro (hex)", accent_light)

    font_display = ask("Tipografía de títulos (Display)", "Outfit")
    font_ui = ask("Tipografía de interfaz (UI)", "Plus Jakarta Sans")
    font_mono = ask("Tipografía monoespaciada (Timers/Badges)", "JetBrains Mono")

    print("\n4) Firebase (ranking mensual opcional — NO guarda secretos)")
    use_firebase = ask_yes_no("¿Usarás Firebase para ranking online?", False)
    firebase_project_id = "tu-proyecto-firebase"
    firebase_project_number = "TU_PROJECT_NUMBER"
    if use_firebase:
        firebase_project_id = ask("Firebase Project ID", firebase_project_id)
        firebase_project_number = ask("Firebase Project Number", firebase_project_number)

    print("\n5) Enlaces y contacto (opcionales)")
    contact_email = ask(
        "Email de contacto (para Política de Privacidad)", "contacto@tu-dominio.com"
    )
    donate_url = ask(
        "URL de donaciones (Ko-fi / BuyMeACoffee / etc.)", "https://tu-sitio.com/donar"
    )
    play_store_url = ask(
        "URL base de tu página de Google Play",
        "https://play.google.com/store/apps/dev?id=TU_ID",
    )

    print("\n6) Carpeta destino")
    default_workspace = str(script_dir.parent / f"juegos-{brand_slug}")
    workspace_dir = ask("Ruta donde instalar tu workspace de juegos", default_workspace)
    init_git = ask_yes_no(
        "¿Inicializar repositorio git y .gitignore seguro en esa carpeta?", True
    )

    cfg = {
        "brandName": brand_name,
        "brandSlug": brand_slug,
        "gameSuffix": game_suffix,
        "skillPrefix": skill_prefix,
        "taglineEs": tagline_es,
        "taglineEn": tagline_en,
        "packageBase": package_base,
        "languages": languages,
        "badges": {
            "es": [badge1_es, badge2_es],
            "en": [badge1_en, badge2_en],
        },
        "colors": {
            "bgDark": bg_dark,
            "panelDark": panel_dark,
            "bgLight": bg_light,
            "accentDark": accent_dark,
            "accentLight": accent_light,
        },
        "fonts": {
            "display": font_display,
            "ui": font_ui,
            "mono": font_mono,
        },
        "firebase": {
            "enabled": use_firebase,
            "projectId": firebase_project_id,
            "projectNumber": firebase_project_number,
        },
        "links": {
            "contactEmail": contact_email,
            "donateUrl": donate_url,
            "playStoreUrl": play_store_url,
        },
        "workspaceDir": workspace_dir,
        "workspaceName": Path(workspace_dir).name,
        "initGit": init_git,
    }

    print("\n-------------------- RESUMEN --------------------")
    print(f"Estudio:       {cfg['brandName']} (sufijo: '{cfg['gameSuffix']}')")
    print(f"Skills:        {cfg['skillPrefix']}-studio, {cfg['skillPrefix']}-idea, ...")
    print(f"Package base:  {cfg['packageBase']}.<juego>")
    print(
        f"Paleta:        Dark {cfg['colors']['bgDark']} | Light {cfg['colors']['bgLight']} | Acento {cfg['colors']['accentDark']}"
    )
    print(
        f"Firebase:      {cfg['firebase']['projectId'] if cfg['firebase']['enabled'] else 'desactivado'}"
    )
    print(f"Destino:       {cfg['workspaceDir']}")
    print("-------------------------------------------------")
    if not ask_yes_no("¿Confirmas la instalación con estos datos?", True):
        print("Instalación cancelada.")
        sys.exit(0)
    return cfg


def install(cfg: dict, script_dir: Path) -> None:
    template_skills = script_dir / "template" / "skills"
    if not template_skills.is_dir():
        raise FileNotFoundError(f"No se encontró {template_skills}")

    workspace_dir = Path(cfg["workspaceDir"]).expanduser().resolve()
    workspace_name = cfg.get("workspaceName") or workspace_dir.name
    brand_upper = re.sub(r"[^A-Z0-9]+", "_", cfg["brandName"].upper()).strip("_")
    brand_dir = workspace_dir / "brand"
    manual_path = brand_dir / "MANUAL_DE_MARCA.md"
    tokens_path = brand_dir / "brand-tokens.json"
    web_catalog_path = brand_dir / "web" / "data" / "games.js"
    skills_dest = workspace_dir / ".agents" / "skills"

    brand_dir.mkdir(parents=True, exist_ok=True)
    skills_dest.mkdir(parents=True, exist_ok=True)

    replacements = {
        "{{WORKSPACE_DIR}}": str(workspace_dir),
        "{{WORKSPACE_NAME}}": workspace_name,
        "{{MANUAL_PATH}}": str(manual_path),
        "{{TOKENS_PATH}}": str(tokens_path),
        "{{WEB_CATALOG_PATH}}": str(web_catalog_path),
        "{{WEB_CATALOG_REL}}": "brand/web/data/games.js",
        "{{FIREBASE_PROJECT_ID}}": cfg["firebase"]["projectId"],
        "{{FIREBASE_PROJECT_NUMBER}}": cfg["firebase"]["projectNumber"],
        "{{PACKAGE_BASE}}": cfg["packageBase"],
        "{{BRAND_UPPER}}": brand_upper,
        "{{BRAND_NAME}}": cfg["brandName"],
        "{{BRAND_SLUG}}": cfg["brandSlug"],
        "{{GAME_SUFFIX}}": cfg["gameSuffix"],
        "{{TAGLINE_ES}}": cfg["taglineEs"],
        "{{TAGLINE_EN}}": cfg["taglineEn"],
        "{{BADGE_1_ES}}": cfg["badges"]["es"][0],
        "{{BADGE_2_ES}}": cfg["badges"]["es"][1],
        "{{BADGE_1_EN}}": cfg["badges"]["en"][0],
        "{{BADGE_2_EN}}": cfg["badges"]["en"][1],
        "{{ACCENT_DARK}}": cfg["colors"]["accentDark"],
        "{{ACCENT_LIGHT}}": cfg["colors"]["accentLight"],
        "{{BG_DARK}}": cfg["colors"]["bgDark"],
        "{{BG_LIGHT}}": cfg["colors"]["bgLight"],
        "{{PANEL_DARK}}": cfg["colors"]["panelDark"],
        "{{FONT_DISPLAY}}": cfg["fonts"]["display"],
        "{{FONT_UI}}": cfg["fonts"]["ui"],
        "{{FONT_MONO}}": cfg["fonts"]["mono"],
        "{{CONTACT_EMAIL}}": cfg["links"]["contactEmail"],
        "{{DONATE_URL}}": cfg["links"]["donateUrl"],
        "{{PLAY_STORE_URL}}": cfg["links"]["playStoreUrl"],
        "{{SKILL_PREFIX}}": cfg["skillPrefix"],
    }

    for skill_dir in sorted(p for p in template_skills.iterdir() if p.is_dir()):
        new_name = re.sub(r"^gc-", f"{cfg['skillPrefix']}-", skill_dir.name)
        target_dir = skills_dest / new_name
        if target_dir.exists():
            shutil.rmtree(target_dir)
        for src_file in skill_dir.rglob("*"):
            if not src_file.is_file():
                continue
            rel = src_file.relative_to(skill_dir)
            out_file = target_dir / rel
            out_file.parent.mkdir(parents=True, exist_ok=True)
            content = src_file.read_text(encoding="utf-8")
            for k, v in replacements.items():
                content = content.replace(k, str(v))
            out_file.write_text(content, encoding="utf-8")

    # Guardar config y brand-tokens.json
    formatted_cfg = json.dumps(cfg, indent=2, ensure_ascii=False)
    tokens_path.write_text(formatted_cfg, encoding="utf-8")
    (workspace_dir / "studio.config.json").write_text(formatted_cfg, encoding="utf-8")

    # Actualizar game-template.json con firebase.enabled y languages
    game_tpl = skills_dest / f"{cfg['skillPrefix']}-studio" / "references" / "game-template.json"
    if game_tpl.is_file():
        gt = json.loads(game_tpl.read_text(encoding="utf-8"))
        gt["firebase"]["enabled"] = bool(cfg["firebase"]["enabled"])
        gt["languages"] = cfg["languages"]
        game_tpl.write_text(json.dumps(gt, indent=2, ensure_ascii=False), encoding="utf-8")

    # Generar MANUAL_DE_MARCA.md
    suffix_txt = cfg["gameSuffix"] or "(sin sufijo)"
    fb_txt = "Sí" if cfg["firebase"]["enabled"] else "No"
    manual_md = f"""# Manual de Marca — {cfg['brandName']}

> **{cfg['taglineEs']}**
> *{cfg['taglineEn']}*

## Identidad
- **Nombre del estudio:** {cfg['brandName']}
- **Sufijo de juegos:** {suffix_txt}
- **Package ID base:** `{cfg['packageBase']}.<juego>`
- **Idiomas:** {', '.join(cfg['languages'])}
- **Badges ES:** `{cfg['badges']['es'][0]}` · `{cfg['badges']['es'][1]}`
- **Badges EN:** `{cfg['badges']['en'][0]}` · `{cfg['badges']['en'][1]}`

## Paleta Base
| Token | Oscuro | Claro |
| --- | --- | --- |
| Fondo | `{cfg['colors']['bgDark']}` | `{cfg['colors']['bgLight']}` |
| Panel | `{cfg['colors']['panelDark']}` | `#FFFFFF` |
| Acento principal | `{cfg['colors']['accentDark']}` | `{cfg['colors']['accentLight']}` |

## Tipografías
- **Display:** `{cfg['fonts']['display']}`
- **UI:** `{cfg['fonts']['ui']}`
- **Monoespaciada:** `{cfg['fonts']['mono']}`

## Enlaces y Contacto
- **Email:** {cfg['links']['contactEmail']}
- **Donaciones:** {cfg['links']['donateUrl']}
- **Google Play:** {cfg['links']['playStoreUrl']}

## Firebase
- **Habilitado:** {fb_txt}
- **Project ID:** `{cfg['firebase']['projectId']}`
"""
    manual_path.write_text(manual_md, encoding="utf-8")

    # Copiar .gitignore seguro
    gitignore_src = script_dir / ".gitignore"
    if gitignore_src.is_file():
        shutil.copy2(gitignore_src, workspace_dir / ".gitignore")

    # git init opcional
    if cfg.get("initGit") and shutil.which("git"):
        if not (workspace_dir / ".git").exists():
            subprocess.run(["git", "init"], cwd=workspace_dir, check=False)

    print(f"\nInstalación completada con éxito en: {workspace_dir}")
    print(f"Skills instaladas en: {skills_dest}")
    print(f"Configuración guardada en: {workspace_dir / 'studio.config.json'}")
    print(
        f"\nSiguiente paso: abre esa carpeta en tu agente de IA (Antigravity, etc.) "
        f"y usa '{cfg['skillPrefix']}-studio' para crear tu primer juego."
    )


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Instalador interactivo para GameCraft Studio Kit."
    )
    parser.add_argument(
        "--config",
        help="Ruta a un archivo JSON de configuración para instalar sin preguntas.",
    )
    args = parser.parse_args()
    script_dir = Path(__file__).resolve().parent

    if args.config:
        cfg_path = Path(args.config)
        cfg = json.loads(cfg_path.read_text(encoding="utf-8"))
    else:
        cfg = interactive_config(script_dir)

    install(cfg, script_dir)


if __name__ == "__main__":
    main()
