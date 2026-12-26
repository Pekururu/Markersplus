param(
    [string]$KeyDirectory = (Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Arma 3 Signing Keys\MarkersPlus'),
    [string]$Signer = 'D:\SteamLibrary\steamapps\common\Arma 3 Tools\DSSignFile\DSSignFile.exe'
)
$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent $PSScriptRoot)
$private = Get-Item -LiteralPath (Join-Path $KeyDirectory 'Markersplus.biprivatekey')
$public = Get-Item -LiteralPath (Join-Path $KeyDirectory 'Markersplus.bikey')
if ((Get-FileHash $public.FullName).Hash -ne 'FD674820B971B1B082961393B625D433F17B4DD9AF0B43EC9278EDD5C4B4D7E0') {
    throw 'Unexpected public key. Check the signing key directory.'
}
$version = hemtt value project.version.short
if ($LASTEXITCODE -or $version -notmatch '^\d+\.\d+\.\d+$') { throw 'Invalid project version' }
hemtt release --no-color
if ($LASTEXITCODE) { throw 'HEMTT release failed' }

$release = Get-Item .hemttout/release
foreach ($name in 'MarkersPlus', 'MarkersPlus_Sync', 'MarkersPlus_UI') {
    Rename-Item -LiteralPath ".hemttout/release/addons/markersplus_$name.pbo" -NewName "$name.pbo"
}
$pbos = @(Get-ChildItem .hemttout/release/addons/*.pbo)
if ($pbos.Count -ne 3) { throw 'Unexpected PBO count' }
New-Item -ItemType Directory -Force .hemttout/release/keys | Out-Null
Copy-Item -LiteralPath $public.FullName -Destination .hemttout/release/keys/
foreach ($pbo in $pbos) {
    & $Signer $private.FullName $pbo.FullName
    if ($LASTEXITCODE) { throw "Signing failed for $pbo" }
    hemtt utils verify $pbo.FullName $public.FullName
    if ($LASTEXITCODE) { throw "Signature verification failed for $pbo" }
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
New-Item -ItemType Directory -Force releases | Out-Null
$temp = Join-Path $release.Parent.FullName "verified-$([guid]::NewGuid()).zip"
$zip = [IO.Compression.ZipFile]::Open($temp, 'Create')
try {
    foreach ($file in Get-ChildItem $release.FullName -Recurse -File -Force) {
        $path = $file.FullName.Substring($release.FullName.Length + 1).Replace('\','/')
        [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, "@MarkersPlus/$path") | Out-Null
    }
} finally {
    $zip.Dispose()
}
Move-Item -LiteralPath $temp -Destination "releases/MarkersPlus-$version.zip" -Force
Get-FileHash "releases/MarkersPlus-$version.zip"
