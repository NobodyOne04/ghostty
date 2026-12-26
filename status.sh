#!/bin/sh
# Read-only: is the installed Ghostty config the one in this repo, and does another file override it?
# Prints setting names, never values: `env = ...` can hold a secret.
cd "$(dirname "$0")" || exit 2
xdg=${XDG_CONFIG_HOME:-$HOME/.config}/ghostty
app="$HOME/Library/Application Support/com.mitchellh.ghostty"
rc=0

if [ ! -r "$xdg/config" ]; then
  echo "missing: $xdg/config"; rc=1
elif cmp -s "$xdg/config" config; then
  echo "ok: $xdg/config matches the repo"
else
  echo "differs: $xdg/config (see: diff $xdg/config $PWD/config)"; rc=1
fi

# the other files Ghostty also loads on macOS; one with only comments changes nothing
for f in "$xdg/config.ghostty" "$app/config" "$app/config.ghostty"; do
  [ -e "$f" ] || continue
  active=$(grep -vE '^[[:space:]]*(#|$)' "$f")
  case $? in
    0) echo "also loaded: $f"; printf '%s\n' "$active" | sed -n 's/^[[:space:]]*\([a-z0-9-]*\)[[:space:]]*=.*/  \1/p'; rc=1 ;;
    1) ;;   # nothing but comments
    *) echo "unreadable: $f"; rc=1 ;;
  esac
done
exit $rc
