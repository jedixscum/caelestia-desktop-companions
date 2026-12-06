#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
plugin_root="$config_home/caelestia/plugins"
destination="$plugin_root/caelestia-desktop-companions"

for required in metadata.json main.qml icon.svg LICENSE assets/pets/companions.svg; do
    if [[ ! -f "$source_dir/$required" ]]; then
        printf 'Missing required plugin file: %s\n' "$required" >&2
        exit 1
    fi
done

mkdir -p "$plugin_root"

if [[ -d "$destination" ]]; then
    backup="$destination.backup.$(date +%Y%m%d-%H%M%S)"
    mv "$destination" "$backup"
    printf 'Previous installation backed up to: %s\n' "$backup"
fi

mkdir -p "$destination"
cp -a "$source_dir/metadata.json" "$source_dir/main.qml" \
      "$source_dir/icon.svg" "$source_dir/LICENSE" "$source_dir/assets" \
      "$destination/"

printf '\nInstalled Caelestia Desktop Companions.\n'
printf 'Plugin directory: %s\n' "$destination"
printf 'Included companions: 24 species + jetpack cat (four-frame idle animation).\n'
printf 'Next: enable “Caelestia Desktop Companions” in Caelestia Plugins.\n'
