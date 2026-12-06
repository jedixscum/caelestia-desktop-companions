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
assert Path("main.qml").is_file()
assert Path("LICENSE").is_file()
assert Path("icon.svg").is_file()
assert Path("assets/pets/companions.svg").is_file()
assert Path("premium-shimeji/metadata.json").is_file()
premium = json.loads(Path("premium-shimeji/metadata.json").read_text())
assert premium["id"] == "desktop-companions"
assert premium["type"] == "quickshell"
assert premium["version"] == "0.4.0"
assert Path("premium-shimeji/main.qml").is_file()
assert Path("premium-shimeji/ShimejiCat.qml").is_file()
assert Path("premium-shimeji/ShimejiSprite.qml").is_file()
assert Path("premium-shimeji/sprites/shime1.png").is_file()
assert Path("premium-shimeji/tests/validate-assets.sh").is_file()

premium_qml = Path("premium-shimeji/ShimejiCat.qml").read_text()
premium_sprite_qml = Path("premium-shimeji/ShimejiSprite.qml").read_text()
for token in ("ShellScreen", "PersistentProperties", "Repeater", "spritePath", "playArea"):
    assert token in premium_qml, f"missing premium kitten feature: {token}"
for token in ("animFrame", "walkRandom", "eatDonut", "FrameAnimation", "MouseArea"):
    assert token in premium_sprite_qml, f"missing premium sprite feature: {token}"

#
    assert token in premium_qml, f"missing premium kitten feature: {token}"

atlas = ET.parse("assets/pets/companions.svg").getroot()
ns = {"svg": "http://www.w3.org/2000/svg"}
assert len(atlas.findall("svg:g", ns)) == 100
assert atlas.attrib["height"] == "2560"
ids = [node.attrib["id"] for node in atlas.iter() if "id" in node.attrib]
assert len(ids) == len(set(ids)), "SVG IDs must be unique"

qml = Path("main.qml").read_text()
required = (
    "PanelWindow", "PersistentProperties", "ListModel", "Image", "sourceClipRect",
    "jetpack", "MouseArea", "Region", "settingsPanel",
    "settings.petsVisible", "settings.movementSpeed",
    "settings.ambientEffects", "settings.showNames",
    "Qt.RightButton", "companions.clear()",
)
for token in required:
    assert token in qml, f"missing expected QML feature: {token}"

species = (
    "cat", "dog", "fox", "bunny", "frog", "duck", "ghost", "slime",
    "penguin", "dragon", "robot", "raccoon", "owl", "capybara",
    "red-panda", "axolotl", "bee", "bat", "panda", "unicorn", "mushroom", "demon", "alien", "drone",
)
for pet in species:
    assert f'"{pet}"' in qml, f"missing species: {pet}"

assert qml.count("companions.get(") >= 16
assert "running: !settings.paused && settings.petsVisible" in qml
assert "assets/pets/companions.svg" in qml
assert "Qt.size(640, 2560)" in qml
assert "Qt.size(640, 2560)" in qml
assert "root.spriteIndex(hitTarget.index)" in qml
assert "speciesCell * 4 + frame" in qml
assert "Math.floor((companions.get(hitTarget.index).phase * 2.0) % 4)" in qml
assert "speciesCell * 4 + frame" in qml
assert "Math.floor((companions.get(hitTarget.index).phase * 2.0) % 4)" in qml
assert "https://" not in qml, "runtime QML should not fetch remote assets"
assert "Qt.LeftButton | Qt.RightButton" in qml
print(f"Manifest and source checks passed ({len(species)} species).")
PY

qmlformat_bin="$(command -v qmlformat || true)"
if [[ -z "$qmlformat_bin" && -x /usr/lib/qt6/bin/qmlformat ]]; then
  qmlformat_bin="/usr/lib/qt6/bin/qmlformat"
fi
if [[ -n "$qmlformat_bin" ]]; then
  "$qmlformat_bin" main.qml >/dev/null
  "$qmlformat_bin" premium-shimeji/main.qml >/dev/null
  echo "Both QML entry points passed syntax parsing."
else
  echo "qmlformat not installed; skipped QML parser check"
fi
