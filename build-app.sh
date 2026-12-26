#!/bin/sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
app="$script_dir/build/UI Interaction.app"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

bundle="$scratch/UI Interaction.app"
mkdir -p "$bundle/Contents/MacOS"
swiftc -module-cache-path "$scratch/cache" "$script_dir/App.swift" -o "$bundle/Contents/MacOS/UIInteraction"
swiftc -module-cache-path "$scratch/cache" "$script_dir/click.swift" -o "$bundle/Contents/MacOS/ui-click"
plutil -lint "$script_dir/Info.plist"
cp "$script_dir/Info.plist" "$bundle/Contents/Info.plist"
codesign --force --sign - "$bundle/Contents/MacOS/ui-click"
codesign --force --sign - "$bundle"
codesign --verify --deep --strict "$bundle"
mkdir -p "$(dirname "$app")"
ditto "$bundle" "$app"
printf '%s\n' "$app"
