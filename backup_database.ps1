
$ErrorActionPreference = "Stop"

# Project folder
Set-Location $PSScriptRoot

# Backup folder
$BackupDir = Join-Path $PSScriptRoot "backups"
New-Item -ItemType Directory -Force -Path $BackupDir | Out-Null

# Backup filename
$Date = Get-Date -Format "yyyy-MM-dd_HH-mm"
$BackupFile = Join-Path $BackupDir "cycle_exam_$Date.sql"

# Get database container ID
$DbContainer = docker compose ps -q db

if (-not $DbContainer) {
    throw "Database container is not running."
}

# Create backup inside container
docker compose exec -T db sh -c 'mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --single-transaction --routines --triggers cycle_exam > /tmp/cycle_exam_backup.sql'

if ($LASTEXITCODE -ne 0) {
    throw "Database backup failed."
}

# Copy backup to Windows
docker cp "${DbContainer}:/tmp/cycle_exam_backup.sql" $BackupFile

if ($LASTEXITCODE -ne 0) {
    throw "Could not copy backup to Windows."
}

# Verify backup
if ((Get-Item $BackupFile).Length -eq 0) {
    throw "Backup file is empty."
}

Write-Host "Backup completed successfully!"
Write-Host "File: $BackupFile"

# Keep only the latest 14 days of backups
Get-ChildItem $BackupDir -Filter "cycle_exam_*.sql" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-14) } |
    Remove-Item -Force
