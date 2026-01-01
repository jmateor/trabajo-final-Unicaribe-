# Comandos para Iniciar el Proyecto

## Opción 1: Inicio Manual (3 Terminales)

### Terminal 1 - Base de Datos (Docker)
```bash
docker compose up -d
```

### Terminal 2 - Backend
```bash
cd backend
npm run dev
```

### Terminal 3 - Frontend
```bash
cd frontend
npm run dev
```

---

## Opción 2: Inicio Rápido (Scripts)

### Windows PowerShell

**Abrir 3 ventanas de PowerShell y ejecutar:**

**Ventana 1:**
```powershell
docker compose up -d
```

**Ventana 2:**
```powershell
cd backend
npm run dev
```

**Ventana 3:**
```powershell
cd frontend
npm run dev
```

---

## Verificación

Después de ejecutar los comandos, verifica:

1. **Docker:**
   ```bash
   docker compose ps
   ```
   Debe mostrar: `inventory_postgres   Up (healthy)`

2. **Backend:**
   - Debe mostrar: `🚀 Server running on http://localhost:3000`
   - Prueba: http://localhost:3000/health

3. **Frontend:**
   - Debe mostrar: `Local: http://localhost:5173/`
   - Abre: http://localhost:5173

---

## Acceso a la Aplicación

1. Abre tu navegador en: **http://localhost:5173**
2. Inicia sesión con:
   - **Usuario:** `admin`
   - **Contraseña:** `Admin123!`

---

## Detener el Proyecto

- **Frontend/Backend:** Presiona `Ctrl+C` en las terminales
- **Docker:** `docker compose down`

---

## Solución de Problemas

### Si el puerto 3000 está ocupado:
```powershell
Get-Process | Where-Object {$_.ProcessName -eq "node"} | Stop-Process -Force
```

### Si el puerto 5173 está ocupado:
```powershell
Get-Process | Where-Object {$_.ProcessName -eq "node"} | Stop-Process -Force
```

### Si Docker no inicia:
```powershell
docker compose down
docker compose up -d
```



