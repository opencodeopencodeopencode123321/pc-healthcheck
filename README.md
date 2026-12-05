# pc-healthcheck

Tiny PowerShell healthcheck script (made for quick local sanity checks).

## What it shows
- OS / uptime
- CPU and memory
- Disk usage
- Top processes by memory

## Run
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\healthcheck.ps1
```

## Save a report
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\save-report.ps1 -OutFile .\health-report.txt
```
