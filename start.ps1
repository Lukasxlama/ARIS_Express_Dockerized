$currentDir = Get-Location
$modelsDir = Join-Path $currentDir "ARIS_Models"

if (!(Test-Path $modelsDir)) {
    New-Item -ItemType Directory -Path $modelsDir
}

Write-Host "Checking/Building ARIS Express Image..." -ForegroundColor Cyan
docker build -t aris-express .

Write-Host "Starting ARIS Express..." -ForegroundColor Green
docker run -d --rm `
    --name aris_app `
    -e DISPLAY=$($env:DISPLAY) `
    -e _JAVA_AWT_WM_NONREPARENTING=1 `
    -v "/tmp/.X11-unix:/tmp/.X11-unix" `
    -v "$($modelsDir -replace '\\', '/'):/root/Documents/ARIS_Express" `
    aris-express
