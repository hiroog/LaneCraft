# Recreate the gallery from the game's own 1920x1080 RGB frame dumps.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationCore
$root = Split-Path -Parent $PSScriptRoot
$gallery = Join-Path $root 'docs/screenshots'
$build = Join-Path $root 'build'
$game = Join-Path $build 'LaneCraft.exe'
if (!(Test-Path -LiteralPath $game)) { throw 'Build build/LaneCraft.exe first (see README.md).' }
New-Item -ItemType Directory -Force -Path $gallery | Out-Null

function Save-LaneFrame([string]$source, [string]$name) {
    $ppm = [IO.File]::ReadAllBytes((Join-Path $build $source))
    $header = "P6`n1920 1080`n255`n"
    $rgb = [byte[]]::new(1920 * 1080 * 3)
    if ($ppm.Length -ne $header.Length + $rgb.Length -or
        [Text.Encoding]::ASCII.GetString($ppm, 0, $header.Length) -ne $header) {
        throw "Unexpected PPM format in $source"
    }
    [Array]::Copy($ppm, $header.Length, $rgb, 0, $rgb.Length)
    $frame = [Windows.Media.Imaging.BitmapSource]::Create(
        1920, 1080, 96, 96, [Windows.Media.PixelFormats]::Rgb24, $null, $rgb, 1920 * 3)
    $png = [Windows.Media.Imaging.PngBitmapEncoder]::new()
    $png.Frames.Add([Windows.Media.Imaging.BitmapFrame]::Create($frame))
    $stream = [IO.File]::Create((Join-Path $gallery "$name.png"))
    try { $png.Save($stream) } finally { $stream.Dispose() }
}

Push-Location $build
try {
    & $game --festival
    if ($LASTEXITCODE -ne 0) { throw 'Festival test failed' }
    Save-LaneFrame 'finale.ppm' 'festival'
    Save-LaneFrame 'hanabi.ppm' 'rainbow'

    # These three tests reuse island.ppm. Save each frame before running the next.
    & $game --test
    if ($LASTEXITCODE -ne 0) { throw 'Water test failed' }
    Save-LaneFrame 'island.ppm' 'crater'
    & $game --test demo
    if ($LASTEXITCODE -ne 0) { throw 'Beach test failed' }
    Save-LaneFrame 'island.ppm' 'coast'
    & $game --test demo salvo
    if ($LASTEXITCODE -ne 0) { throw 'Chain test failed' }
    Save-LaneFrame 'island.ppm' 'chain'
} finally {
    Pop-Location
}
