#!/bin/bash
# Harmless drill: only touches files inside the dedicated test folder
SAMPLES="$HOME/drill/samples"
[ -d "$SAMPLES" ] || { echo "Target folder missing"; exit 1; }

cd "$SAMPLES" || exit 1
for f in ./*.txt; do
  echo "CORRUPTED DATA - DRILL $(date)" > "$f"
done
sha256sum -- * > "$HOME/drill/checksums_after.txt"
echo "Corruption drill complete."
