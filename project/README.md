# MongoDB Backup Script (Bash)

This script:
- Takes MongoDB backup using mongodump
- Compresses it
- Uploads to Azure Blob Storage
- Deletes backups older than 10 days

## Setup

1. Install:
- mongodump
- Azure CLI

2. Copy env file:
cp .env.example .env

3. Add your credentials

## Run

chmod +x mongo-backup.sh
./mongo-backup.sh