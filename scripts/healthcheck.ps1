$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
$uptime = (Get-Date) - $os.LastBootUpTime
$cpu = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name
$memTotalGb = [math]::Round($cs.TotalPhysicalMemory/1GB,2)
$memFreeGb  = [math]::Round($os.FreePhysicalMemory/1MB/1024,2)
$memUsedGb  = [math]::Round($memTotalGb - $memFreeGb,2)

Write-Output "=== PC Healthcheck ==="
Write-Output ("Host: {0}" -f $env:COMPUTERNAME)
Write-Output ("OS:   {0}" -f $os.Caption.Trim())
Write-Output ("Uptime: {0}d {1}h {2}m" -f $uptime.Days,$uptime.Hours,$uptime.Minutes)
Write-Output ("CPU:  {0}" -f $cpu.Trim())
Write-Output ("RAM:  {0} / {1} GB used" -f $memUsedGb,$memTotalGb)
Write-Output ""
Write-Output "Disks:"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
  $size=[math]::Round($_.Size/1GB,1); $free=[math]::Round($_.FreeSpace/1GB,1); $used=[math]::Round($size-$free,1)
  $pct = if ($size -gt 0) { [math]::Round(($used/$size)*100,0) } else { 0 }
  Write-Output ("  {0}  {1}/{2} GB used ({3}%)" -f $_.DeviceID,$used,$size,$pct)
}
Write-Output ""
Write-Output "Top processes (by working set):"
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 8 Name,Id,@{n='MemMB';e={[math]::Round($_.WorkingSet64/1MB,0)}} | Format-Table -AutoSize | Out-String | Write-Output
