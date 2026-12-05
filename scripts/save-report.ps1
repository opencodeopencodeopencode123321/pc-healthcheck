param(
  [string]$OutFile
)

$report = & powershell -ExecutionPolicy Bypass -File "$PSScriptRoot\healthcheck.ps1"
if ($OutFile) {
  [System.IO.File]::WriteAllText($OutFile, (($report -join [Environment]::NewLine) + [Environment]::NewLine), (New-Object System.Text.UTF8Encoding($false)))
  Write-Output "Wrote report to $OutFile"
} else {
  $report
}
