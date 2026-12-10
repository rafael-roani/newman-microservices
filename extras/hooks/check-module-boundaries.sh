#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): warns Claude when a Java file imports an
# ".internal." package of ANOTHER module. Read-only; changes nothing.
input="$(cat)"
file="$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*"\([^"]*\)"$/\1/')"
case "$file" in *.java) ;; *) exit 0 ;; esac
[ -f "$file" ] || exit 0
pkg="$(grep -m1 -E '^package ' "$file" | sed -E 's/package ([^;]+);.*/\1/')"
[ -n "$pkg" ] || exit 0
violations=""
while IFS= read -r imp; do
  target="$(printf '%s' "$imp" | sed -E 's/^import (static )?([^;]+);.*/\2/')"
  owner="${target%%.internal.*}"
  case "$pkg" in "$owner"|"$owner".*) ;; *) violations="$violations\n  $target";; esac
done < <(grep -E '^import (static )?[a-zA-Z0-9_.]+\.internal\.' "$file")
if [ -n "$violations" ]; then
  printf 'Boundary violation in %s (package %s): imports internal of another module:%b\nUse the module'"'"'s public API or an event (skill ms-modular-monolith-spring).\n' "$file" "$pkg" "$violations" >&2
  exit 2
fi
exit 0
