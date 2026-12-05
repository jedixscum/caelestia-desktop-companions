# Contributing

1. Keep the plugin source-only and avoid mandatory network downloads.
2. Test with the Caelestia KDE port and Quickshell version you intend to support.
3. Keep the overlay non-privileged; never require root.
4. Include reproduction steps and relevant Quickshell/Caelestia versions with bug reports.
5. New companions should have a distinct silhouette, palette, and behavior rather than only a renamed color.

Before submitting a change, run the static checks in `tests/check-qml.sh` and smoke-test `quickshell -p ./main.qml` in a separate session.
