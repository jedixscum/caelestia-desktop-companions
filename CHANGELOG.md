# Changelog

## 0.3.0

- Replaced the basic Canvas-drawn blobs with a custom 21-cell SVG sprite atlas.
- Added distinct illustrated silhouettes, shaded bodies, outlined features, expressive faces, species markings, and cheek highlights.
- Added a dedicated jetpack-cat illustration with a detailed backpack and flame exhaust.
- Reworked pet rendering around Qt Quick Image clipping, smooth scaling, and independent idle bob/tilt animation.
- Added automated SVG XML, sprite-count, and unique-gradient-ID validation.


## 0.2.0

- Expanded the roster from 11 to 20 companion species.
- Added individual pet names and randomized moods.
- Added sleepy-eye expressions and mood-adjusted movement.
- Added species-specific facial markings, wings, gills, horns, and tail details.
- Added optional ambient sparkles and pet name labels.
- Added a persistent settings panel for labels, effects, and movement speed.
- Added pause/resume and hide/show controls that do not destroy the overlay.
- Added right-click dismissal for individual companions and a clear-all control.
- Replaced the previous one-way hide action with a reversible visibility toggle.
- Updated documentation, metadata, and automated source checks.

## 0.1.0

- Initial source-only Quickshell companion overlay.
- Added 11 species, a species picker, random spawning, dragging, and jetpack cat flight.
- Added click-through input mask and GitHub Actions source validation.
