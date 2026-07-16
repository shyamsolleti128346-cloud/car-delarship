$nodeDir = "C:\Users\shyam\node_portable"
$nodeZip = "$nodeDir\node.zip"
$nodeBin = "$nodeDir\node-v20.12.2-win-x64"

# 1. Download and Extract Portable Node if it doesn't exist
if (-not (Test-Path "$nodeBin\node.exe")) {
    New-Item -ItemType Directory -Force -Path $nodeDir | Out-Null
    Write-Host "Downloading a portable version of Node.js so you don't require admin rights..."
    Invoke-WebRequest -Uri "https://nodejs.org/dist/v20.12.2/node-v20.12.2-win-x64.zip" -OutFile $nodeZip
    Write-Host "Extracting Node.js (this make take 1-2 minutes)..."
    Expand-Archive -Force -Path $nodeZip -DestinationPath $nodeDir
    Remove-Item $nodeZip
}

# 2. Add local Node to path for this session
$env:Path = "$nodeBin;" + $env:Path
Write-Host "Node version loaded:"
node -v

# 3. Install Backend Dependencies
Write-Host "`nInstalling Backend Packages..."
cd "C:\Users\shyam\OneDrive\Desktop\Car Delarship\backend"
npm install

# 4. Install Frontend Dependencies
Write-Host "`nInstalling Frontend Packages..."
cd "C:\Users\shyam\OneDrive\Desktop\Car Delarship\frontend"
npm install

Write-Host "`nAll 'extensions' and dependencies are fully installed!"
