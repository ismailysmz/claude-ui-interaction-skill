#!/bin/sh
set -eu

source_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
skill_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills/ui-interaction"

if [ -e "$skill_dir" ]; then
    printf 'Skill already exists at %s\n' "$skill_dir" >&2
    exit 1
fi

build_dir=$(mktemp -d)
trap 'rm -rf "$build_dir"' EXIT
swiftc -module-cache-path "$build_dir/cache" "$source_dir/click.swift" -o "$build_dir/ui-click"
mkdir -p "$(dirname "$skill_dir")"
mkdir "$skill_dir"
install -m 644 "$source_dir/SKILL.md" "$source_dir/click.swift" "$skill_dir/"
install -m 755 "$build_dir/ui-click" "$skill_dir/ui-click"
printf 'Installed in %s\n' "$skill_dir"
