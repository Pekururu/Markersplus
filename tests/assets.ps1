# Run from the repository root. Check the paths used by existing missions and plans.
$ErrorActionPreference = 'Stop'
foreach ($addon in 'MarkersPlus', 'MarkersPlus_Sync', 'MarkersPlus_UI') {
    $prefix = Get-Content -LiteralPath (Join-Path "addons/$addon" '$PBOPREFIX$') -Raw
    if ($prefix.Trim() -cne $addon.ToLowerInvariant()) { throw "Changed PBO prefix for $addon" }
}

$config = Get-Content addons/MarkersPlus/config.cpp -Raw
if ($config -cnotmatch 'class\s+mplus_supress\s*:') { throw 'Missing legacy mplus_supress class' }
$icons = [regex]::Matches($config, 'icon\s*=\s*"markersplus\\data\\img\\([^"]+)"') |
    ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$masters = Get-ChildItem artwork/icons/*.svg | ForEach-Object { "$($_.BaseName)_ca.paa" }
$textures = Get-ChildItem addons/MarkersPlus/data/img/*.paa
if ($icons.Count -lt 50) { throw "Only $($icons.Count) distinct marker textures referenced" }
foreach ($files in @($masters, $textures.Name)) {
    $difference = Compare-Object $icons $files -CaseSensitive
    if ($difference) { throw "Marker source or texture mismatch: $($difference.InputObject)" }
}
if (!(Test-Path tools/build_icons.py -PathType Leaf)) { throw 'Missing SVG build script' }
# Arma draws no map text when the drawIcon texture is empty.
$emptyIcons = Get-ChildItem addons -Recurse -Filter *.sqf | Select-String -SimpleMatch 'drawIcon [""'
if ($emptyIcons) { throw "Empty drawIcon texture hides map text: $emptyIcons" }
