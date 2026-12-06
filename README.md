# Caelestia Desktop Companions

A source-only Quickshell desktop-pet plugin for Caelestia KDE. It adds a collection of Shimeji-style desktop companions, including the signature black cat with a visual jetpack.

**Release:** 0.5.0  
**Plugin ID:** `caelestia-desktop-companions`  
**Runtime:** Caelestia KDE / Quickshell / Plasma 6 Wayland

## What's included

- **24 selectable companion species:** cat, dog, fox, bunny, frog, duck, ghost, slime, penguin, dragon, robot, raccoon, owl, capybara, red panda, axolotl, bee, bat, panda, unicorn, mushroom, demon, alien, and drone.
- **Jetpack black cat:** a dedicated illustrated atlas cell with a metal backpack, exhaust flame, and floating flight movement.
- **Individual personalities:** randomized names and moods; sleepy companions move more slowly.
- **Four-frame idle animation:** every companion has a four-cell idle loop, combined with independent wandering, bobbing, and flight movement.
- **Companion collection:** up to 16 pets at once, with a species picker and random companion button.
- **Direct interaction:** drag pets to reposition them, left-click to toggle flight, and right-click to dismiss an individual pet.
- **Quick controls:** pause/resume, show/hide pets, and a compact settings panel.
- **Persistent preferences:** visibility, name labels, ambient sparkles, and movement speed survive Quickshell config reloads.
- **Click-through desktop:** only the toolbar, panels, and companion hitboxes accept pointer input.
- **Self-contained source:** no network access, telemetry, downloaded runtime assets, or root privileges.

The complete multi-character plugin is at the **repository root**. The separate `premium-shimeji/` directory is only the single-cat alternative. Installing that subdirectory alone will give you only the cat, not the companion collection.

## Install the full collection

Run these commands from a terminal:

```bash
git clone https://github.com/jedixscum/caelestia-desktop-companions.git
cd caelestia-desktop-companions
bash install.sh
```

The installer copies the complete root plugin—including its manifest, QML entry point, and 24-species artwork atlas—to:

```
~/.config/caelestia/plugins/caelestia-desktop-companions
```

Then open Caelestia's Plugins page, enable **Caelestia Desktop Companions**, and restart the shell using the shell restart control shown by your Caelestia build. Disable the separately installed **Shimeji Cat** plugin first so two full-screen desktop overlays do not run on top of each other.

The installer backs up an existing installation of this plugin rather than deleting it.

## Controls

| Control | Action |
| --- | --- |
| Choose | Open the 24-species picker and spawn the selected pet |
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
- Runs as the current user; no elevated privileges or system setting changes.
- The full-screen panel uses a Quickshell input mask so desktop clicks outside companion and control hitboxes should pass through.
- Input-region behavior can vary by compositor and Quickshell version. If the overlay intercepts desktop clicks or does not render, disable the plugin and inspect Quickshell logs.
- Do not run the full collection and the standalone `premium-shimeji/` cat overlay simultaneously.

## Validation

GitHub Actions checks the manifest, QML syntax, SVG XML validity, unique sprite IDs, all 100 animation frames (25 characters × 4 frames), the full companion roster, and interaction hooks. CI source checks are not a substitute for a live desktop smoke test on your exact Caelestia / Quickshell version.

Run local checks with:

```bash
bash tests/check-qml.sh
```

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CHANGELOG.md](CHANGELOG.md).

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
