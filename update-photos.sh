#!/bin/bash
# Rebuilds photos.json from the photos/<stop>/ folders so the trip page shows your own photos.
# Also converts iPhone HEIC files to JPG and shrinks very large photos (keeps the site fast).
# Usage:  ./update-photos.sh   then   git add -A && git commit -m "Add photos" && git push
set -e
cd "$(dirname "$0")"
MAX=1800   # longest side in pixels

shopt -s nullglob nocaseglob
mkdir -p photos/_originals

for f in photos/*/*.heic; do
  out="${f%.*}.jpg"
  echo "Converting $f -> $out"
  sips -s format jpeg "$f" --out "$out" >/dev/null
  mkdir -p "photos/_originals/$(basename "$(dirname "$f")")"
  mv "$f" "photos/_originals/$(basename "$(dirname "$f")")/"
done

for f in photos/*/*.{jpg,jpeg,png,webp}; do
  [[ "$f" == photos/_originals/* ]] && continue
  w=$(sips -g pixelWidth "$f" 2>/dev/null | awk '/pixelWidth/{print $2}')
  h=$(sips -g pixelHeight "$f" 2>/dev/null | awk '/pixelHeight/{print $2}')
  if [[ -n "$w" && -n "$h" ]] && (( w > MAX || h > MAX )); then
    echo "Resizing $f (${w}x${h})"
    sips -Z $MAX "$f" >/dev/null
  fi
done

{
  echo "{"
  first=1
  for d in photos/*/; do
    key=$(basename "$d")
    [[ "$key" == _originals ]] && continue
    files=( "$d"*.{jpg,jpeg,png,webp} )
    (( ${#files[@]} == 0 )) && continue
    IFS=$'\n' files=( $(printf '%s\n' "${files[@]}" | sort) ); unset IFS
    (( first )) || echo ","
    first=0
    printf '  "%s": [' "$key"
    sep=""
    for f in "${files[@]}"; do
      esc=$(printf '%s' "$f" | sed 's/\\/\\\\/g; s/"/\\"/g')
      printf '%s"%s"' "$sep" "$esc"; sep=", "
    done
    printf ']'
  done
  echo ""
  echo "}"
} > photos.json

echo "photos.json updated:"
cat photos.json
