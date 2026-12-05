# Caelestia Desktop Companions

A source-only Quickshell desktop-pet plugin for Caelestia KDE. It adds a lively group of tiny animated companions, including the signature black cat with a working visual jetpack.

**Release:** 0.4.0  
**Plugin ID:** `caelestia-desktop-companions`  
**Runtime:** Caelestia KDE / Quickshell / Plasma 6 Wayland

## What's included

- **20 companion species:** cat, dog, fox, bunny, frog, duck, ghost, slime, penguin, dragon, robot, raccoon, owl, capybara, red panda, axolotl, bee, bat, panda, and unicorn.
- **Jetpack black cat:** its own illustrated atlas cell, detailed metal backpack, bright exhaust flame, and floating flight movement.
- **Individual personalities:** randomized names and moods; sleepy pets move more slowly and blink with sleepy eyes.
- **Animated movement:** independent wandering, bobbing, flight, and idle variation.
- **Companion collection:** up to 16 pets at once, with a species picker and random companion button.
- **Direct interaction:** drag pets to reposition them, left-click to toggle flight, and right-click to dismiss an individual pet.
- **Quick controls:** pause/resume, show/hide pets without closing the overlay, and a compact settings panel.
- **Persistent preferences:** pause state, visibility, name labels, ambient sparkles, and movement speed survive Quickshell config reloads.
- **Click-through desktop:** only the toolbar, popovers, and pet hitboxes accept pointer input; the rest of the transparent overlay passes clicks through.
- **Self-contained source:** no network access, telemetry, downloaded assets, binary blobs, or root privileges.

The original 20-species collection and jetpack cat remain intact. A separate `premium-shimeji/` plugin folder adds an optional standalone kitten companion with custom illustrated artwork, idle motion, dragging, and a compact menu. Install that folder instead of running both full-screen overlays together.

## Install

### Nexus / community plugin store

The Caelestia community store is maintained separately at [caelestia-kde/plugins](https://github.com/caelestia-kde/plugins). A plugin appears in Nexus's official browser only after its store contribution is reviewed and merged. This repository by itself does not force-add an entry to the official store.

If your Nexus build supports adding a custom Git source, use:

`https://github.com/jedixscum/caelestia-desktop-companions`

If Nexus only reads the official community index, use the manual test below until the store contribution is accepted.

### Manual test

From a terminal:

```sh
git clone https://github.com/jedixscum/caelestia-desktop-companions.git
cd caelestia-desktop-companions
quickshell -p ./main.qml
```

Stop the test instance with Ctrl+C. Do not start a second copy if the plugin is already loaded by your shell.

## Controls

| Control | Action |
| --- | --- |
| Choose | Open the 20-species picker and spawn the selected pet |
| ＋ Friend | Spawn a random companion |
| Jetpack cat | Spawn a flying black cat |
| Pause / play | Pause or resume autonomous movement |
| Gear | Open the settings panel |
| Circle | Hide or show all pets while leaving the toolbar available |
| Left-click a pet | Toggle its flight state |
| Drag a pet | Reposition it |
| Right-click a pet | Remove that pet |

The settings panel toggles name labels and ambient sparkles, adjusts movement speed, clears all pets, and closes itself.

## Compatibility and safety

- Target: Caelestia KDE on KDE Plasma 6 Wayland with Quickshell.
- The plugin runs as the current user. It does not install KWin effects, change system settings, or require elevated privileges.
- The full-screen panel uses a Quickshell input mask so desktop clicks outside companion and control hitboxes should pass through.
- Input-region behavior can vary by compositor and Quickshell version. If the overlay intercepts desktop clicks or does not render, disable the plugin and inspect the Quickshell logs.
- The plugin does not import or replace Shimeji assets. Avoid running multiple full-screen pet overlays if they conflict.

## Validation status

GitHub Actions checks the manifest, QML syntax, SVG XML validity, unique sprite gradient IDs, all 21 atlas cells, companion roster, and interaction hooks. `qmllint` is run by the test script when installed.

CI source checks are not a substitute for a runtime test on your exact Caelestia / Quickshell version. The plugin still needs a live desktop smoke test for rendering, click-through behavior, dragging, and reload persistence.

## Development

Run the local checks with:

```sh
bash tests/check-qml.sh
```

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
