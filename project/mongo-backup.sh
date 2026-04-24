#!/bin/bash   
set -e

# Load env variables
source .env

TIMESTAMP=$(date +%F-%H-%M)
BACKUP_DIR="./backup/$TIMESTAMP"

mkdir -p "$BACKUP_DIR"

echo "Starting MongoDB backup..."

mongodump --uri="$MONGO_URI" --out "$BACKUP_DIR"

echo "Compressing backup..."
tar -czf "$BACKUP_DIR.tar.gz" -C ./backup "$TIMESTAMP"

echo "Uploading to Azure Blob..."

az storage blob upload \
  --container-name mongo-backups \
  --file "$BACKUP_DIR.tar.gz" \
  --name "$TIMESTAMP.tar.gz" \
  --account-name "$AZURE_STORAGE_ACCOUNT" \
  --account-key "$AZURE_STORAGE_KEY" \
  --overwrite true

echo "🧹 Cleaning old backups..."

DELETE_BEFORE=$(date -d "-10 days" +%F)

az storage blob list \
  --container-name mongo-backups \
  --account-name "$AZURE_STORAGE_ACCOUNT" \
  --account-key "$AZURE_STORAGE_KEY" \
  --query "[?to_string(name) < '$DELETE_BEFORE'].name" -o tsv |
while read blob; do
  if [ -n "$blob" ]; then
    echo "Deleting: $blob"
    az storage blob delete \
      --container-name mongo-backups \
      --name "$blob" \
      --account-name "$AZURE_STORAGE_ACCOUNT" \
      --account-key "$AZURE_STORAGE_KEY"
  fi
done

echo "Backup completed successfully!"