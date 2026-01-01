# Script para iniciar el proyecto completo

Write-Host "=== INVENTORY MANAGEMENT SYSTEM ===" -ForegroundColor Cyan
Write-Host ""

# Verificar Docker
Write-Host "1. Verificando Docker..." -ForegroundColor Yellow
$docker = docker ps --filter "name=inventory_postgres" --format "{{.Names}}" 2>&1
if ($docker -match "inventory_postgres") {
    Write-Host "   ✓ Docker PostgreSQL está corriendo" -ForegroundColor Green
} else {
    Write-Host "   ✗ Docker PostgreSQL NO está corriendo" -ForegroundColor Red
    Write-Host "   Iniciando Docker..." -ForegroundColor Yellow
    docker compose up -d
    Start-Sleep -Seconds 5
}

Write-Host ""

# Verificar Backend
Write-Host "2. Verificando Backend..." -ForegroundColor Yellow
$backend = Get-NetTCPConnection -LocalPort 3000 -ErrorAction SilentlyContinue
if ($backend) {
    Write-Host "   ✓ Backend ya está corriendo en puerto 3000" -ForegroundColor Green
} else {
    Write-Host "   ✗ Backend NO está corriendo" -ForegroundColor Red
    Write-Host "   Para iniciar el backend, abre una nueva terminal y ejecuta:" -ForegroundColor Yellow
    Write-Host "   cd backend" -ForegroundColor White
    Write-Host "   npm run dev" -ForegroundColor White
}

Write-Host ""

# Verificar Frontend
Write-Host "3. Verificando Frontend..." -ForegroundColor Yellow
$frontend = Get-NetTCPConnection -LocalPort 5173 -ErrorAction SilentlyContinue
if ($frontend) {
    Write-Host "   ✓ Frontend ya está corriendo en puerto 5173" -ForegroundColor Green
} else {
    Write-Host "   ✗ Frontend NO está corriendo" -ForegroundColor Red
    Write-Host "   Para iniciar el frontend, abre una nueva terminal y ejecuta:" -ForegroundColor Yellow
    Write-Host "   cd frontend" -ForegroundColor White
    Write-Host "   npm run dev" -ForegroundColor White
}

Write-Host ""
Write-Host "=== INSTRUCCIONES ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "Para iniciar el proyecto completo, necesitas 3 terminales:" -ForegroundColor White
Write-Host ""
Write-Host "TERMINAL 1 - Base de Datos (ya está corriendo):" -ForegroundColor Yellow
Write-Host "  docker compose up -d" -ForegroundColor Gray
Write-Host ""
Write-Host "TERMINAL 2 - Backend:" -ForegroundColor Yellow
Write-Host "  cd backend" -ForegroundColor Gray
Write-Host "  npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "TERMINAL 3 - Frontend:" -ForegroundColor Yellow
Write-Host "  cd frontend" -ForegroundColor Gray
Write-Host "  npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "Luego abre tu navegador en: http://localhost:5173" -ForegroundColor Green
Write-Host ""



