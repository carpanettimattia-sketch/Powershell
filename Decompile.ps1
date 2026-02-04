# Setup Paths
$jarDir = "C:\Users\Public\Application\To_Decompile"
$exportSourceDir = "C:\Users\Public\Application\Cameo_Source_Code"

# Automatically find the Vineflower JAR in the folder
$vfJar = Get-ChildItem "C:\Users\Public\Application\vineflower*.jar" | Select-Object -ExpandProperty FullName -First 1

if (!$vfJar) {
    Write-Error "Could not find Vineflower JAR in C:\Users\Public\Application\"
    return
}

Write-Host "Using Decompiler: $vfJar" -ForegroundColor Cyan

if (!(Test-Path $exportSourceDir)) { New-Item -ItemType Directory -Path $exportSourceDir }

$jars = Get-ChildItem -Path $jarDir -Filter *.jar

foreach ($jar in $jars) {
    $specificOutputDir = Join-Path $exportSourceDir $jar.BaseName
    if (!(Test-Path $specificOutputDir)) { New-Item -ItemType Directory -Path $specificOutputDir }
    
    Write-Host "Processing: $($jar.Name)" -ForegroundColor Yellow
    
    # We use & to call java and wrap paths in double quotes
    & java -jar "$vfJar" -dgs=1 -rsy=1 "$($jar.FullName)" "$specificOutputDir"
}