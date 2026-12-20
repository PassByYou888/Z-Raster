param(
  [string]$Bin = (Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) "Binary"),
  [string]$FfmpegDir = $env:FFMPEG_PREBUILT_WIN64
)

$ErrorActionPreference = "Stop"
$demos = @(
  @("_217_PrimitiveLanguage", "--ui-shot"),
  @("_219_VectorPaths", "--ui-shot"),
  @("_225_UIPoster", "--ui-shot"),
  @("_226_PlasmaField", "--ui-shot"),
  @("_234_WireframeTorus", "--ui-shot"),
  @("_267_ImageCodecQualityLab", "--ui-shot"),
  @("_322_Coord3DLab", "--ui-shot"),
  @("_333_Gallery", "--shot"),
  @("_280_Chart_Overview", "--auto=30"),
  @("_281_Chart_Trends", "--auto=30"),
  @("_285_Chart_Dashboard", "--auto=30"),
  @("_601_CvTool_Overview", "--selftest"),
  @("_001_H264_ReaderWriterLab", "-auto"),
  @("_002_H264_EncoderLab", "-auto"),
  @("_003_H264_DecoderLab", "-auto"),
  @("_001_H265_ReaderWriterLab", "-auto"),
  @("_002_H265_EncoderLab", "-auto"),
  @("_003_H265_DecoderLab", "-auto"),
  @("_900_FFmpegVsPascalCodec", "--auto")
)

if ($FfmpegDir) { $env:PATH = $FfmpegDir + ";" + $env:PATH }
$failed = @()
Push-Location $Bin
foreach ($d in $demos) {
  $name = $d[0]
  $arg = $d[1]
  $exe = Join-Path $Bin ($name + ".exe")
  if (-not (Test-Path -LiteralPath $exe)) {
    Write-Host ("MISSING exe: " + $exe)
    $failed += $name
    continue
  }
  $runArgs = @()
  if ($name -eq "_333_Gallery") {
    $runArgs = @("--shot", (Join-Path $Bin ($name + "_screen.png")), "--size", "1600x900")
  } else {
    $runArgs = @($arg)
  }
  Write-Host ("===== RUN " + $name + " " + ($runArgs -join " "))
  $quoted = @()
  foreach ($a in $runArgs) {
    if ($a -match "\s") { $quoted += ('"' + $a + '"') } else { $quoted += $a }
  }
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = $exe
  $psi.Arguments = ($quoted -join " ")
  $psi.UseShellExecute = $false
  $psi.WorkingDirectory = $Bin
  $p = [System.Diagnostics.Process]::Start($psi)
  if (-not $p.WaitForExit(180000)) {
    $p.Kill()
    Write-Host "TIMEOUT"
    $failed += $name
  } else {
    $code = $p.ExitCode
    Write-Host ("exit=" + $code)
    if ($code -ne 0) { $failed += $name }
  }
}
Pop-Location
if ($failed.Count -gt 0) {
  Write-Host ("Run failed for: " + ($failed -join ", "))
  exit 1
}
Write-Host ("Ran " + $demos.Count + " demos; screenshots/logs are in " + $Bin)