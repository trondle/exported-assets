# push-assets.ps1
# Run this script from PowerShell to extract the zip and push to GitHub
# Usage: .\push-assets.ps1

$zipPath = "$env:USERPROFILE\Downloads\exported-assets (2).zip"
$extractPath = "$env:TEMP\exported-assets-extract"
$repoUrl = "https://github.com/trondle/exported-assets.git"
$repoPath = "$env:TEMP\exported-assets-repo"

Write-Host "=== Exported Assets Pusher ===" -ForegroundColor Cyan

# Check zip exists
if (-not (Test-Path $zipPath)) {
    Write-Error "Zip file not found: $zipPath"
    exit 1
}

# Clean up old extraction
if (Test-Path $extractPath) { Remove-Item $extractPath -Recurse -Force }
New-Item -ItemType Directory -Path $extractPath | Out-Null

# Extract main zip
Write-Host "Extracting $zipPath..." -ForegroundColor Yellow
Expand-Archive -Path $zipPath -DestinationPath $extractPath -Force

# Find and extract any nested zip files recursively
function Expand-NestedZips {
    param([string]$Path)
    $zips = Get-ChildItem -Path $Path -Filter "*.zip" -Recurse
    foreach ($zip in $zips) {
        $destDir = [System.IO.Path]::Combine($zip.DirectoryName, $zip.BaseName)
        Write-Host "  Extracting nested zip: $($zip.Name)" -ForegroundColor Yellow
        Expand-Archive -Path $zip.FullName -DestinationPath $destDir -Force
        Remove-Item $zip.FullName -Force
        # Recurse into newly extracted content
        Expand-NestedZips -Path $destDir
    }
}

Expand-NestedZips -Path $extractPath
Write-Host "Extraction complete!" -ForegroundColor Green

# Clone repo
if (Test-Path $repoPath) { Remove-Item $repoPath -Recurse -Force }
Write-Host "Cloning repository..." -ForegroundColor Yellow
git clone $repoUrl $repoPath

# Copy extracted files into repo
Write-Host "Copying files to repo..." -ForegroundColor Yellow
$extractedItems = Get-ChildItem -Path $extractPath
foreach ($item in $extractedItems) {
    Copy-Item -Path $item.FullName -Destination $repoPath -Recurse -Force
}

# Commit and push
Set-Location $repoPath
git add --all
git commit -m "Add extracted assets from exported-assets.zip"
git push origin main

Write-Host "Done! Files pushed to https://github.com/trondle/exported-assets" -ForegroundColor Green
Set-Location $env:USERPROFILE
