# Ejecutar desde la raiz del proyecto:
# powershell -ExecutionPolicy Bypass -File .\preparar_sql.ps1 -Origen .\Dump20261103.sql
param([string]$Origen = ".\Dump20261103.sql")
$destino = ".\docker\init\01-citas_medicas.sql"
New-Item -ItemType Directory -Force -Path ".\docker\init" | Out-Null
if (-not (Test-Path $Origen)) { throw "No encuentro el respaldo SQL: $Origen" }
$lineas = Get-Content -Path $Origen -Encoding UTF8
$limpias = $lineas | Where-Object { $_ -notmatch '^\s*SET\s+(@MYSQLDUMP_TEMP_LOG_BIN\s*=|@@SESSION\.SQL_LOG_BIN\s*=|@@GLOBAL\.GTID_PURGED\s*=)' }
[System.IO.File]::WriteAllLines((Join-Path (Get-Location) $destino), [string[]]$limpias, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "SQL preparado en $destino"
Write-Host "IMPORTANTE: el SQL puede contener datos de personas y contrasenas. No publicarlo en GitHub."
