#!/bin/bash
# Example only. Test in a disposable directory before production use.
set -Eeuo pipefail
MOUNTPOINT="${MOUNTPOINT:-/srv/video}"
DIR="${1:-/srv/video/CAMERA_ID}"
START_FREE=15
TARGET_FREE=25
MIN_AGE_MINUTES=10
DRY_RUN="${DRY_RUN:-1}"

if ! mountpoint -q "$MOUNTPOINT"; then
  echo "Refusing: expected filesystem is not mounted at $MOUNTPOINT" >&2
  exit 1
fi
case "$DIR/" in
  "$MOUNTPOINT/"*) ;;
  *) echo "Refusing: target directory is outside expected mount: $DIR" >&2; exit 1 ;;
esac
if [[ ! -d "$DIR" ]]; then
  echo "Refusing: target directory does not exist: $DIR" >&2
  exit 1
fi
free_percent() { df -P "$DIR" | awk 'NR==2 {gsub(/%/, "", $5); print 100-$5}'; }
free="$(free_percent)"
if (( free >= START_FREE )); then
  echo "No cleanup needed; free space: ${free}%"
  exit 0
fi
while (( free < TARGET_FREE )); do
  file="$(find "$DIR" -maxdepth 1 -type f -name '*.mp4' -mmin +"$MIN_AGE_MINUTES" -printf '%T@ %p\n' | sort -n | head -n 1 | cut -d' ' -f2- || true)"
  if [[ -z "$file" ]]; then
    echo "No eligible completed recordings; free space: ${free}%" >&2
    exit 1
  fi
  if [[ "$DRY_RUN" == "1" ]]; then
    echo "DRY RUN: would delete: $file"
    exit 0
  fi
  echo "Deleting: $file"
  rm -- "$file"
  free="$(free_percent)"
done
echo "Cleanup complete; free space: ${free}%"
