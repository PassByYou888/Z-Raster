param(
  [string]$Lazbuild = "C:\lazarus\lazbuild.exe",
  [switch]$Run
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$bin = Join-Path $root "Binary"
$tmp = Join-Path $root "Temp\lib\shared"
New-Item -ItemType Directory -Force -Path $bin | Out-Null
New-Item -ItemType Directory -Force -Path $tmp | Out-Null

$demos = @(
  "_001_H264_ReaderWriterLab",
  "_001_H265_ReaderWriterLab",
  "_002_H264_EncoderLab",
  "_002_H265_EncoderLab",
  "_003_H264_DecoderLab",
  "_003_H265_DecoderLab",
  "_217_PrimitiveLanguage",
  "_219_VectorPaths",
  "_225_UIPoster",
  "_226_PlasmaField",
  "_234_WireframeTorus",
  "_267_ImageCodecQualityLab",
  "_280_Chart_Overview",
  "_281_Chart_Trends",
  "_285_Chart_Dashboard",
  "_322_Coord3DLab",
  "_333_Gallery",
  "_601_CvTool_Overview",
  "_900_FFmpegVsPascalCodec"
)

$failed = @()
foreach ($name in $demos) {
  $lpi = Join-Path $root "$name\$name.lpi"
  if (-not (Test-Path -LiteralPath $lpi)) {
    Write-Host "MISSING project: $lpi"
    $failed += $name
    continue
  }
  $ok = $false
  for ($attempt = 1; $attempt -le 2 -and -not $ok; $attempt++) {
    Write-Host "===== BUILD $name (attempt $attempt)"
    Push-Location (Join-Path $root $name)
    $out = & $Lazbuild $lpi 2>&1 | Out-String -Width 240
    $code = $LASTEXITCODE
    Pop-Location
    if ($code -eq 0) {
      $ok = $true
    } else {
      $log = Join-Path $env:TEMP ("zr_build_" + $name + ".log")
      Set-Content -LiteralPath $log -Value $out -Encoding UTF8
      Write-Host ("FAILED (exit=$code), log: $log")
      ($out -split "`n") | Where-Object { $_ -match "Error:|Fatal:" } | Select-Object -Last 8 | ForEach-Object { Write-Host ("  " + $_.Trim()) }
    }
  }
  if (-not $ok) { $failed += $name }
}

# CVTool demo assets live next to the executable, named after the executable.
$assets = @(
  @("_601_CvTool_Overview\cvtool_lena.png", "_601_CvTool_Overview_lena.png"),
  @("_601_CvTool_Overview\cvtool_shapes.png", "_601_CvTool_Overview_shapes.png")
)
foreach ($pair in $assets) {
  $src = Join-Path $root $pair[0]
  $dst = Join-Path $bin $pair[1]
  if (Test-Path -LiteralPath $src) {
    Copy-Item -LiteralPath $src -Destination $dst -Force
  } else {
    Write-Host ("MISSING asset: " + $src)
  }
}

if ($failed.Count -gt 0) {
  Write-Host ("Build failed for: " + ($failed -join ", "))
  exit 1
}
Write-Host ("Built " + $demos.Count + " demos into " + $bin)

if ($Run) {
  # FFmpeg 9.0.2 DLL directory may be supplied for the FFmpeg comparison lab.
  if ($env:FFMPEG_PREBUILT_WIN64) {
    $env:PATH = $env:FFMPEG_PREBUILT_WIN64 + ";" + $env:PATH
  }
  & (Join-Path $root "Run_Demos.ps1") -Bin $bin
  exit $LASTEXITCODE
}