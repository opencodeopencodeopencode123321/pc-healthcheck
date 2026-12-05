param(
  [string]$OutFile
)

$report = & powershell -ExecutionPolicy Bypass -File "$PSScriptRoot\healthcheck.ps1"
if ($OutFile) {
  $report | Set-Content -LiteralPath $OutFile -Encoding UTF8
  Write-Output "Wrote report to $OutFile"
} else {
  $report
}
