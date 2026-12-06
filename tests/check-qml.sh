#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
command -v python >/dev/null

python - <<'PY'
import json
import xml.etree.ElementTree as ET
from pathlib import Path

manifest = json.loads(Path("metadata.json").read_text())
assert manifest["id"] == "caelestia-desktop-companions"
assert manifest["type"] == "quickshell"
assert manifest["version"] == "0.5.0"
assert manifest["license"] == "GPL-3.0-or-later"
for path in ("main.qml", "LICENSE", "icon.svg", "assets/pets/companions.svg"):
    assert Path(path).is_file(), f"missing root plugin file: {path}"

premium = json.loads(Path("premium-shimeji/metadata.json").read_text())
assert premium["id"] == "shimeji-cat"
assert premium["type"] == "quickshell"
assert premium["version"] == "1.1.0"
for path in (
    "premium-shimeji/main.qml",
    "premium-shimeji/ShimejiCat.qml",
    "premium-shimeji/ShimejiSprite.qml",
    "premium-shimeji/sprites/shime1.png",
    "premium-shimeji/tests/validate-assets.sh",
):
    assert Path(path).is_file(), f"missing original Shimeji Cat file: {path}"

premium_qml = Path("premium-shimeji/ShimejiCat.qml").read_text()
sprite_qml = Path("premium-shimeji/ShimejiSprite.qml").read_text()
for token in ("ShellScreen", "Repeater", "spritePath", "playArea", "spriteRegions"):
    assert token in premium_qml, f"missing original cat plugin feature: {token}"
for token in ("animFrame", "walkRandom", "eatDonut", "FrameAnimation", "MouseArea"):
    assert token in sprite_qml, f"missing original cat animation feature: {token}"

atlas = ET.parse("assets/pets/companions.svg").getroot()
ns = {"svg": "http://www.w3.org/2000/svg"}
assert atlas.attrib["width"] == "640" and atlas.attrib["height"] == "2560"
assert len(atlas.findall("svg:g", ns)) == 100, "expected 25 characters × 4 frames"
ids = [node.attrib["id"] for node in atlas.iter() if "id" in node.attrib]
assert len(ids) == len(set(ids)), "SVG IDs must be unique"

qml = Path("main.qml").read_text()
required = (
    "PanelWindow", "PersistentProperties", "ListModel", "Image", "sourceClipRect",
    "jetpack", "MouseArea", "Region", "settingsPanel",
    "settings.petsVisible", "settings.movementSpeed",
    "settings.ambientEffects", "settings.showNames",
    "Qt.RightButton", "companions.clear()",
    "Qt.size(640, 2560)", "speciesCell * 4 + frame",
)
for token in required:
    assert token in qml, f"missing expected QML feature: {token}"
species = (
    "cat", "dog", "fox", "bunny", "frog", "duck", "ghost", "slime",
    "penguin", "dragon", "robot", "raccoon", "owl", "capybara",
    "red-panda", "axolotl", "bee", "bat", "panda", "unicorn",
    "mushroom", "demon", "alien", "drone",
)
for pet in species:
    assert f'"{pet}"' in qml, f"missing species: {pet}"
assert "running: !settings.paused && settings.petsVisible" in qml
assert "root.spriteIndex(hitTarget.index)" in qml
assert "https://" not in qml, "runtime QML must not fetch remote assets"
assert "Qt.LeftButton | Qt.RightButton" in qml
print(f"PASS: root plugin, {len(species)} species, 100 atlas frames, and original cat source validated.")
PY

bash premium-shimeji/tests/validate-assets.sh

qmlformat_bin="$(command -v qmlformat || true)"
if [[ -z "$qmlformat_bin" && -x /usr/lib/qt6/bin/qmlformat ]]; then
  qmlformat_bin="/usr/lib/qt6/bin/qmlformat"
fi
if [[ -n "$qmlformat_bin" ]]; then
  "$qmlformat_bin" main.qml >/dev/null
  "$qmlformat_bin" premium-shimeji/main.qml >/dev/null
  "$qmlformat_bin" premium-shimeji/ShimejiCat.qml >/dev/null
  "$qmlformat_bin" premium-shimeji/ShimejiSprite.qml >/dev/null
  echo "PASS: all QML entry points and sprite components parsed."
else
  echo "qmlformat not installed; QML parser check skipped."
fi
