# Genera dist\director-proyecto.skill (un zip con la carpeta de la skill, sin los casos de prueba).
# Las entradas del zip usan '/' como separador, como exige el formato ZIP, para que el paquete se
# instale igual en Windows, Linux y macOS. Compress-Archive de Windows PowerShell 5.1 escribe '\',
# y en Linux o macOS cada archivo quedaba con un nombre como 'director-proyecto\SKILL.md'.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$origen = Join-Path (Join-Path $PSScriptRoot 'skills') 'director-proyecto'
$dist   = Join-Path $PSScriptRoot 'dist'
$skill  = Join-Path $dist 'director-proyecto.skill'

New-Item -ItemType Directory -Force -Path $dist | Out-Null
Remove-Item $skill -Force -ErrorAction SilentlyContinue

$base  = (Resolve-Path $origen).Path.TrimEnd('\', '/')
$evals = Join-Path $base 'evals'
$archivos = Get-ChildItem -Path $base -Recurse -File |
    Where-Object { -not $_.FullName.StartsWith($evals + [IO.Path]::DirectorySeparatorChar) } |
    Sort-Object FullName

$zip = [System.IO.Compression.ZipFile]::Open($skill, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($f in $archivos) {
        $relativa = $f.FullName.Substring($base.Length + 1) -replace '\\', '/'
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip, $f.FullName, "director-proyecto/$relativa",
            [System.IO.Compression.CompressionLevel]::Optimal)
    }
}
finally {
    $zip.Dispose()
}
Write-Host "Paquete generado: $skill"
