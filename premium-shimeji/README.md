# Shimeji Cat — Caelestia plugin

A desktop companion for Caelestia using the **original 46 transparent PNG frames** supplied in this package. The artwork is loaded directly from `sprites/shime1.png` through `sprites/shime46.png`; it is not redrawn, vectorized, recolored, or packed into a lossy sprite sheet.

## Features

- Original 128 × 128 RGBA sprite frames with their transparency preserved.
- One cat by default; the plugin's setting allows 1–10 cats.
- Desktop-floor wandering, turning at screen edges, gravity, and mouse drag/release physics.
- Frame animations for walking, idle, sleeping, looking up, tumbling, climbing poses, sitting, and eating.
- Uses the Caelestia taskbar position/thickness to place the walking floor above the bar.
- Per-screen instances through the Caelestia background-widget plugin API.

## Requirements

- Caelestia 2.3 or newer.
- Quickshell and the Caelestia plugin environment.

## Install

Install this folder as a Caelestia plugin using the shell's plugin manager/Nexus import flow. If installing manually, copy the **entire `shimeji-cat` directory** (not just the QML files) into the plugin directory recognized by your Caelestia installation. Keep the `sprites/` directory beside `ShimejiCat.qml`.

The exact plugin directory can differ by Caelestia installation, so this package deliberately does not guess a destination or overwrite an existing plugin.

## Configuration

The plugin exposes `petCount` in its metadata (1–10, default 1). `spritePath` in `ShimejiCat.qml` can be changed to another directory containing the same numbered PNG frames. It accepts a relative path, an absolute path, `~/...`, or `root:/...`.

## Validation

Run `bash tests/validate-assets.sh` from this directory. It verifies all 46 frames exist, are 128 × 128 RGBA PNGs, and that the frame names used by the QML animation map exist.

## Attribution and license

This is the supplied Shimeji Cat plugin source, retaining its GPL-3.0-or-later license and upstream attribution. See `LICENSE` and `metadata.json`.
