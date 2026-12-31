#!/usr/bin/env bash
# Install skills by category, or all categories.
set -uo pipefail
cd "$(dirname "$0")"
DEST="$HOME/workspace/custom-skills"
CATS=()
while [ $# -gt 0 ]; do
  case "$1" in
    --dest) DEST="$2"; shift 2;;
    *) CATS+=("$1"); shift;;
  esac
done
[ ${#CATS[@]} -eq 0 ] && CATS=(all)
mkdir -p "$DEST"
install_cat() {
  local cat="$1" n=0
  [ -d "categories/$cat" ] || { echo "unknown category: $cat"; return; }
  for skill in categories/"$cat"/*/; do
    name="$(basename "$skill")"
    cp -r "$skill" "$DEST/$name"
    find "$DEST/$name" -name '*.b64' | while read -r f; do
      base64 -d "$f" > "${f%.b64}" && rm "$f"
    done
    n=$((n+1))
  done
  echo "$cat: $n skills"
}
if [ "${CATS[0]}" = "all" ]; then
  for d in categories/*/; do install_cat "$(basename "$d")"; done
else
  for c in "${CATS[@]}"; do install_cat "$c"; done
fi
echo "Done. Skills in $DEST: $(ls -d "$DEST"/*/ 2>/dev/null | wc -l)"
