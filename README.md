# Caelestia Desktop Companions

A source-first Quickshell desktop-pet plugin for Caelestia KDE. Tiny companions wander, hop, nap, react to clicks, and (for the signature black cat) fly around with a jetpack.

> Early development preview. The first release is a functional prototype; compatibility with the exact Nexus source-installer path and your installed Caelestia build still needs a local smoke test.

## Current prototype

- Transparent, full-screen Quickshell overlay.
- Several companion species: cat, dog, fox, bunny, frog, duck, ghost, slime, penguin, dragon, robot.
- Up to 16 companions at once, with independent movement.
- Autonomous wandering, bouncing, occasional idle pauses and jetpack flight.
- Click a companion to toggle its flight state; drag companions around.
- Small on-screen controls to add a random friend, add the jetpack cat, and hide the overlay.
- No network access, telemetry, external services, or binary dependencies.

## Install from source

The plugin is structured as a standalone Quickshell source plugin with a root `metadata.json` and `main.qml`.

1. Open Caelestia Nexus → Settings → Plugins.
2. Use the source/repository installation option (if present in your installed Nexus build).
3. Enter `https://github.com/jedixscum/caelestia-desktop-companions`.
4. Install/enable **Caelestia Desktop Companions**.

If your Nexus version only accepts repositories listed in the community store, this personal repository will not appear there automatically. The store is maintained separately at https://github.com/caelestia-kde/plugins; a store listing requires a separate contribution/merge there. Do not replace your existing Shimeji plugin.

### Manual source smoke test

Clone the repository and launch the QML entry with Quickshell in a test session:

```sh
git clone https://github.com/jedixscum/caelestia-desktop-companions.git
cd caelestia-desktop-companions
quickshell -p ./main.qml
```

Stop the test instance with Ctrl+C. Do not run a second copy alongside an installed copy.

## Controls

- Click a companion: toggle jetpack flight (all species use a playful float/bounce effect).
- Drag: reposition a companion.
- **Choose**: open the species picker and spawn a specific companion.
- **＋ Friend**: spawn a random species.
- **Jetpack cat**: spawn the signature black cat with flight enabled.
- **×**: hide the overlay (restart/reload the plugin to show it again).

## Compatibility and safety

- Target: Caelestia KDE port on KDE Plasma 6 Wayland with Quickshell.
- The plugin is an ordinary user-space QML overlay; it does not install KWin effects, change window rules, or require root. Its input mask is limited to companion hitboxes and the control strip so ordinary desktop clicks pass through elsewhere.
- Overlay input behavior varies by compositor/Quickshell version. If it intercepts desktop clicks or fails to render, disable it in Nexus and report the shell/Quickshell versions plus logs.
- The plugin does not currently integrate with or import Shimeji assets. It is designed to coexist with Shimeji, but avoid enabling two full-screen pet overlays if they conflict.

## Development

The current renderer uses Canvas-drawn vector-style characters so the initial source install has no external asset downloads. The project is intentionally structured so original sprite sheets and additional animation packs can be added later.

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
