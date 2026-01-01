# Script para iniciar el frontend
Write-Host "=== INICIANDO FRONTEND ===" -ForegroundColor Cyan
Write-Host ""

# Cambiar al directorio del frontend
Set-Location "C:\Users\emartinez\OneDrive - Miniari\Pictures\Carpeta\frontend"

Write-Host "Directorio: $(Get-Location)" -ForegroundColor Gray
Write-Host ""
Write-Host "Iniciando servidor frontend..." -ForegroundColor Yellow
Write-Host ""

# Iniciar el servidor
npm run dev



