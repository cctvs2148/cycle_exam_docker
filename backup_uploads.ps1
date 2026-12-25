
$ErrorActionPreference = "Stop"

Set-Location $PSScriptRoot

$SourceFolder = Join-Path $PSScriptRoot "uploads"
$BackupFolder = Join-Path $PSScriptRoot "backups\uploads"

New-Item -ItemType Directory -Force -Path $BackupFolder | Out-Null

if (!(Test-Path $SourceFolder)) {
    throw "Uploads folder not found: $SourceFolder"
}

$Date = Get-Date -Format "yyyy-MM-dd_HH-mm"
$ZipFile = Join-Path $BackupFolder "uploads_$Date.zip"

$Files = Get-ChildItem $SourceFolder -Recurse -File -Force

if ($Files.Count -eq 0) {
    Write-Host "Uploads folder is empty. No backup created."
    exit 0
}

Compress-Archive -Path "$SourceFolder\*" -DestinationPath $ZipFile -CompressionLevel Optimal

if (!(Test-Path $ZipFile) -or (Get-Item $ZipFile).Length -eq 0) {
    throw "Upload backup failed."
}

Write-Host "Upload backup completed successfully!"
Write-Host "Backup file: $ZipFile"

# Retain latest 14 days
Get-ChildItem $BackupFolder -Filter "uploads_*.zip" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-14) } |
    Remove-Item -Force
