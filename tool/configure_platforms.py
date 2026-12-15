#!/usr/bin/env python3
"""Customise the files that `flutter create` generates (idempotent).

Run after `flutter create --platforms=android,web .`:
  * web/manifest.json  -> app name, colours, description (PWA install prompt)
  * web/index.html     -> title, description, theme-color
  * android manifest   -> launcher label

Missing files or patterns only produce a warning, never a failure.
"""
import json
import pathlib
import re
import sys

APP_NAME = "Titan Life OS"
SHORT_NAME = "Titan"
DESCRIPTION = "Offline-first fitness and life management app."
BACKGROUND = "#0E0F12"
THEME = "#FF6A3D"

root = pathlib.Path(__file__).resolve().parent.parent
warnings = []


def patch_manifest():
    path = root / "web" / "manifest.json"
    if not path.exists():
        warnings.append("web/manifest.json not found")
        return
    data = json.loads(path.read_text(encoding="utf-8"))
    data.update(
        name=APP_NAME,
        short_name=SHORT_NAME,
        description=DESCRIPTION,
        background_color=BACKGROUND,
        theme_color=THEME,
        display="standalone",
    )
    path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    print("patched web/manifest.json")


def patch_index():
    path = root / "web" / "index.html"
    if not path.exists():
        warnings.append("web/index.html not found")
        return
    html = path.read_text(encoding="utf-8")
    html = re.sub(r"<title>.*?</title>", f"<title>{APP_NAME}</title>", html, count=1, flags=re.S)
    html = re.sub(
        r'(<meta name="description" content=")[^"]*(")',
        lambda m: m.group(1) + DESCRIPTION + m.group(2),
        html,
        count=1,
    )
    html = re.sub(
        r'(<meta name="apple-mobile-web-app-title" content=")[^"]*(")',
        lambda m: m.group(1) + APP_NAME + m.group(2),
        html,
        count=1,
    )
    if 'name="theme-color"' not in html:
        html = html.replace("<title>", f'<meta name="theme-color" content="{THEME}">\n  <title>', 1)
    path.write_text(html, encoding="utf-8")
    print("patched web/index.html")


def patch_android():
    path = root / "android" / "app" / "src" / "main" / "AndroidManifest.xml"
    if not path.exists():
        warnings.append("AndroidManifest.xml not found")
        return
    xml = path.read_text(encoding="utf-8")
    new = re.sub(r'android:label="[^"]*"', f'android:label="{APP_NAME}"', xml, count=1)
    if new == xml and f'android:label="{APP_NAME}"' not in xml:
        warnings.append("android:label not found")
    path.write_text(new, encoding="utf-8")
    print("patched AndroidManifest.xml")


patch_manifest()
patch_index()
patch_android()
for w in warnings:
    print(f"WARNING: {w}", file=sys.stderr)
