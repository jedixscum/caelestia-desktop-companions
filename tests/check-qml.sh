#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
command -v python >/dev/null
python - <<'PY'
import json
from pathlib import Path
m = json.loads(Path("metadata.json").read_text())
assert m["id"] == "caelestia-desktop-companions"
assert m["type"] == "quickshell"
assert m["version"]
assert Path("main.qml").is_file()
qml = Path("main.qml").read_text()
for token in ("PanelWindow", "ListModel", "Canvas", "jetpack", "MouseArea"):
    assert token in qml, f"missing expected QML token: {token}"
print("metadata and QML smoke checks passed")
PY
if command -v qmllint >/dev/null; then
  qmllint main.qml
else
  echo "qmllint not installed; skipped QML parser check"
fi
