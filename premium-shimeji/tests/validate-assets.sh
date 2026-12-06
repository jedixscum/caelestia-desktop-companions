#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 - <<'PY'
from pathlib import Path
import re
import struct

root = Path.cwd()
sprites = root / 'sprites'
missing = [f'shime{i}.png' for i in range(1, 47) if not (sprites / f'shime{i}.png').is_file()]
if missing:
    raise SystemExit('Missing sprite frames: ' + ', '.join(missing))
for i in range(1, 47):
    path = sprites / f'shime{i}.png'
    data = path.read_bytes()
    if data[:8] != b'\x89PNG\r\n\x1a\n':
        raise SystemExit(f'Not a PNG: {path}')
    width, height = struct.unpack('>II', data[16:24])
    if (width, height) != (128, 128):
        raise SystemExit(f'Unexpected dimensions for {path}: {width}x{height}')
    if data[25] != 6:
        raise SystemExit(f'Expected RGBA PNG color type 6: {path}')
qml = (root / 'ShimejiSprite.qml').read_text()
used = set()
for group in re.findall(r'\b(?:idle|walk|sleep|lookUp|roll|climb|tumble|eatDonut|eatMouse|eatIceCream|sit):\s*\[([^]]+)\]', qml):
    used.update(int(n) for n in re.findall(r'\d+', group))
if not used or any(n < 1 or n > 46 for n in used):
    raise SystemExit(f'Invalid frame reference(s): {sorted(used)}')
print(f'PASS: all 46 original 128x128 RGBA frames present; animation references valid ({len(used)} unique frames).')
PY
