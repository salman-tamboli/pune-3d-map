#!/usr/bin/env bash
# Gets the Pune 3D map (about 62 MB, once per machine) and prints its folder on the last line: PUNE_MAP=/path
# Order: $PUNE_MAP_DIR, a checkout next to the working folder, the cache, the project repo, the public copy in the portfolio repo.
C="${XDG_CACHE_HOME:-$HOME/.cache}/pune-3d-map"; ok(){ [ -f "$1/render/shots.mjs" ] && [ -f "$1/data/icons.json" ] && [ -d "$1/data/tiles/base/14" ]; }
found=""; for d in "$PUNE_MAP_DIR" "$PWD" "$PWD/pune-3d-map" "$PWD/../pune-3d-map" "$PWD/pune-map" /home/user/pune-3d-map /home/user/salman-tamboli.github.io/pune-map "$C/repo" "$C/site/pune-map"; do [ -n "$d" ] && ok "$d" && { found=$(cd "$d" && pwd); break; }; done
export GIT_TERMINAL_PROMPT=0
case "$found" in "$C"/*) timeout 40 git -C "$found" pull -q --ff-only 2>/dev/null || true;; esac      # cached copy: pick up map improvements
if [ -z "$found" ]; then mkdir -p "$C"; T=$(mktemp -d "$C/get.XXXX")
  if git clone -q --depth 1 https://github.com/salman-tamboli/pune-3d-map "$T/repo" 2>/dev/null && ok "$T/repo"; then rm -rf "$C/repo"; mv "$T/repo" "$C/repo"; found="$C/repo"
  else for b in main claude/cool-knuth-7t60eq; do rm -rf "$T/site"
    git clone -q --depth 1 --filter=blob:none --sparse --branch "$b" https://github.com/salman-tamboli/salman-tamboli.github.io "$T/site" 2>/dev/null && git -C "$T/site" sparse-checkout set pune-map 2>/dev/null && ok "$T/site/pune-map" && { rm -rf "$C/site"; mv "$T/site" "$C/site"; found="$C/site/pune-map"; break; }; done; fi
  rm -rf "$T"; fi
[ -z "$found" ] && { echo "Could not get the map. Attach the repository salman-tamboli/pune-3d-map to this session (add_repo in a cloud session), or set PUNE_MAP_DIR to a copy of it." >&2; exit 1; }
for t in node ffmpeg; do command -v $t >/dev/null || echo "missing: $t (needed to render)" >&2; done
(cd "$found/render" && node -e "require('playwright')" 2>/dev/null) || echo "missing: Playwright. Run: npm i -g playwright && npx playwright install chromium" >&2
echo "PUNE_MAP=$found"
