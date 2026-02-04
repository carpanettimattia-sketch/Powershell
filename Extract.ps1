# 1. Set your paths
$cameoFolder = "C:\Users\Public\Application\Cameo_Systems_Modeler_2026x_HF1_no_install" # Change to your path
$destinationFolder = "C:\Users\Public\Application\Cameo_Libraries_Export"

# 2. Create destination if it doesn't exist
if (!(Test-Path $destinationFolder)) {
    New-Item -ItemType Directory -Path $destinationFolder
}

# 3. Find and Copy all JARs
Write-Host "Searching for JAR files in: $cameoFolder..." -ForegroundColor Cyan

$jarFiles = Get-ChildItem -Path $cameoFolder -Filter *.jar -Recurse -ErrorAction SilentlyContinue

foreach ($file in $jarFiles) {
    Write-Host "Copying: $($file.Name)" -ForegroundColor Gray
    Copy-Item -Path $file.FullName -Destination $destinationFolder -Force
}

Write-Host "`nDone! Total JARs extracted: $($jarFiles.Count)" -ForegroundColor Green
Write-Host "Files located at: $destinationFolder" -ForegroundColor Green