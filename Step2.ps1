$source = "C:\Users\Public\Application\Cameo_Libraries_Export"
$proprietaryPath = "C:\Users\Public\Application\To_Decompile"
$publicPath = "C:\Users\Public\Application\Library_Reference"

# Create directories
New-Item -ItemType Directory -Force $proprietaryPath, $publicPath

$allJars = Get-ChildItem -Path $source -Filter *.jar

foreach ($jar in $allJars) {
    # Logic to identify proprietary files
    if ($jar.Name -match "^(com\.nomagic|com\.dassault|simulation|sysml|requirements|brand_api|CATMBSE|FcsClient|sgi-api|launcher|decryptor|invpend|HelloTool)") {
        Copy-Item $jar.FullName $proprietaryPath
    } else {
        # Everything else is infrastructure
        Copy-Item $jar.FullName $publicPath
    }
}

$pCount = (Get-ChildItem $proprietaryPath).Count
$lCount = (Get-ChildItem $publicPath).Count
Write-Host "Filtered! Proprietary: $pCount | Public: $lCount" -ForegroundColor Green