# exported-assets

GitHub repository for assets exported from project.

## Quick Setup (Windows)

To upload and extract the zip file into this repository, open **PowerShell** and run:

```powershell
# Download and run the helper script
cd $env:USERPROFILE\Downloads
git clone https://github.com/trondle/exported-assets.git
cd exported-assets
.\push-assets.ps1
```

The `push-assets.ps1` script will:
1. Extract `exported-assets (2).zip` from your Downloads folder
2. Recursively unpack any nested zip files
3. Copy all files into the repository
4. Commit and push everything to GitHub

## Manual Upload

Alternatively, you can:
1. Right-click `exported-assets (2).zip` in Windows Explorer → **Extract All**
2. Go to https://github.com/trondle/exported-assets/upload/main
3. Drag the extracted folder contents into the upload area
4. Click **Commit changes**
