#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
command -v python >/dev/null

python - <<'PY'
import json
from pathlib import Path

manifest = json.loads(Path("metadata.json").read_text())
assert manifest["id"] == "caelestia-desktop-companions"
assert manifest["type"] == "quickshell"
assert manifest["version"] == "0.2.0"
assert manifest["license"] == "GPL-3.0-or-later"
assert Path("main.qml").is_file()
assert Path("LICENSE").is_file()
assert Path("icon.svg").is_file()

qml = Path("main.qml").read_text()
required = (
    "PanelWindow", "PersistentProperties", "ListModel", "Canvas",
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
    "red-panda", "axolotl", "bee", "bat", "panda", "unicorn",
)
for pet in species:
    assert f'"{pet}"' in qml, f"missing species: {pet}"

assert qml.count("companions.get(") >= 16
assert "running: !settings.paused && settings.petsVisible" in qml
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
  echo "QML syntax parsing passed."
else
  echo "qmlformat not installed; skipped QML parser check"
fi
