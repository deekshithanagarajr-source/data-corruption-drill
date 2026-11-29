#!/bin/bash
# shellcheck source=/dev/null
source "$HOME/drill/sas.conf"
SAMPLES="$HOME/drill/samples"

curl -sS -f -o /tmp/restore.tar.gz \
  "https://${STORAGE_ACCOUNT}.blob.core.windows.net/backups/samples_backup.tar.gz?${SAS}"

tar xzf /tmp/restore.tar.gz -C "$SAMPLES"

cd "$SAMPLES" || exit 1
sha256sum -- * > "$HOME/drill/checksums_restored.txt"

if diff "$HOME/drill/checksums_before.txt" "$HOME/drill/checksums_restored.txt"; then
  echo "RESTORE SUCCESSFUL - checksums match"
else
  echo "RESTORE FAILED"
fi
