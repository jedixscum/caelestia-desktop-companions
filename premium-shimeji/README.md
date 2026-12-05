# Desktop Companions — Premium Shimeji Cat

This is an optional standalone Caelestia / Quickshell plugin folder in this repository. Use it as a single-cat alternative to the main 20-species overlay; do not run both full-screen overlays at once. It introduces **Mochi**, an original cream kitten companion drawn in a polished, soft-shaded Shimeji-inspired style.

## Features

- One Mochi companion on every connected monitor
- Transparent desktop layer with a click mask, so clicks pass through everywhere except Mochi and the small companion menu
- Gentle idle bob and smooth autonomous wandering along the screen edge
- Edge turning and horizontal mirroring
- Drag Mochi anywhere on the current monitor
- Left-click to hop; right-click or double-click for the menu
- Pause/resume wandering, toggle the name label, and cycle companion size
- Preferences preserved through Quickshell PersistentProperties
- No background daemon, web runtime, network access, or extra native plugin

## Install

1. Clone or download the repository.
2. In Caelestia Nexus, open **Meta → Settings → Plugins**.
3. Choose the option to install a plugin you built yourself.
4. Select the `premium-shimeji` folder (the folder containing this `metadata.json`).
5. Enable **Desktop Companions**. Restart the shell only if Nexus does not load the new plugin immediately.

## Controls

| Input | Action |
| --- | --- |
| Left-click Mochi | Hop |
| Right-click or double-click | Open/close the companion menu |
| Drag | Move Mochi |
| Wandering | Pause or resume autonomous movement |
| Show/Hide name | Toggle the name label |
| Size | Cycle through 176, 200, 224, and 128 px |

## Development

Run the plugin directly with Quickshell:

```sh
qs -p main.qml
```

The artwork is bundled locally in `assets/pets/cream-kitten.svg`; the SVG contains the original transparent character image, so the plugin does not download assets at runtime.

## Compatibility

The manifest declares Caelestia shell compatibility from 2.3 onward. The UI uses Quickshell `PanelWindow`, `Region`, `Variants`, and Qt Quick types.

## License

GPL-3.0-or-later. See the repository's `LICENSE` file.