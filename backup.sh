#!/bin/bash
# shellcheck source=/dev/null
source "$HOME/drill/sas.conf"
SAMPLES="$HOME/drill/samples"

cd "$SAMPLES" || exit 1
sha256sum -- * > "$HOME/drill/checksums_before.txt"

tar czf /tmp/samples_backup.tar.gz -C "$SAMPLES" .

if curl -sS -f -X PUT \
  -H "x-ms-blob-type: BlockBlob" \
  --data-binary @/tmp/samples_backup.tar.gz \
  "https://${STORAGE_ACCOUNT}.blob.core.windows.net/backups/samples_backup.tar.gz?${SAS}"; then
  echo "Backup complete."
else
  echo "BACKUP FAILED"
  exit 1
fi
