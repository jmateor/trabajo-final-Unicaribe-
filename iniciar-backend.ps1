# Script para iniciar el backend
Write-Host "=== INICIANDO BACKEND ===" -ForegroundColor Cyan
Write-Host ""

# Detener procesos Node existentes
Write-Host "Deteniendo procesos Node existentes..." -ForegroundColor Yellow
Get-Process | Where-Object {$_.ProcessName -eq "node"} | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# Cambiar al directorio del backend
Set-Location "C:\Users\emartinez\OneDrive - Miniari\Pictures\Carpeta\backend"

Write-Host "Directorio: $(Get-Location)" -ForegroundColor Gray
Write-Host ""
Write-Host "Iniciando servidor backend..." -ForegroundColor Yellow
Write-Host ""

# Iniciar el servidor
npm run dev



