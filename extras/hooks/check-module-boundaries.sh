#!/usr/bin/env bash
# Hook PostToolUse (Edit|Write): avisa o Claude quando um arquivo Java importa
# um pacote ".internal." de OUTRO modulo. Leitura apenas; nao altera nada.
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
  printf 'Violacao de fronteira em %s (pacote %s): importa internal de outro modulo:%b\nUse a API publica do modulo ou um evento (skill ms-monolito-modular-spring).\n' "$file" "$pkg" "$violations" >&2
  exit 2
fi
exit 0
