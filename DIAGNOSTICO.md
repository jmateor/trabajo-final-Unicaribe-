# Guía de Diagnóstico - Sistema de Inventario

## Checklist de Verificación

### 1. Base de Datos (Docker PostgreSQL)

**Verificar estado:**
```bash
docker compose ps
```

**Deberías ver:**
```
NAME                 STATUS
inventory_postgres   Up (healthy)
```

**Si NO está corriendo:**
```bash
docker compose up -d
```

**Verificar puerto:**
- PostgreSQL debe estar en puerto **5433** (no 5432)
- Verifica en `docker-compose.yml`: `"5433:5432"`

---

### 2. Backend (Node.js/Express)

**Verificar que esté corriendo:**
```bash
netstat -ano | findstr ":3000"
```

**Deberías ver:**
```
TCP    0.0.0.0:3000   LISTENING
```

**Si NO está corriendo:**
```bash
cd backend
npm run dev
```

**Verificar respuesta del servidor:**
Abre en el navegador: http://localhost:3000/health

**Deberías ver:**
```json
{"status":"ok"}
```

**Revisar logs del backend:**
- Mira la terminal donde ejecutaste `npm run dev`
- Busca errores en rojo
- Errores comunes:
  - `ECONNREFUSED` → Base de datos no está corriendo
  - `P1000` o `P1001` → Error de autenticación de base de datos
  - `EADDRINUSE` → Puerto 3000 ya está en uso

---

### 3. Frontend (React/Vite)

**Verificar que esté corriendo:**
```bash
netstat -ano | findstr ":5173"
```

**Deberías ver:**
```
TCP    0.0.0.0:5173   LISTENING
```

**Si NO está corriendo:**
```bash
cd frontend
npm run dev
```

**Abrir en navegador:**
http://localhost:5173

---

### 4. Configuración de Archivos .env

#### Backend (`backend/.env`):
```env
DATABASE_URL="postgresql://postgres:postgres@localhost:5433/inventory_db?schema=public"
JWT_SECRET="your-super-secret-jwt-key-change-in-production-minimum-32-characters"
PORT=3000
```

**⚠️ IMPORTANTE:** El puerto debe ser **5433** (no 5432)

#### Frontend (`frontend/.env`):
```env
VITE_API_BASE_URL=http://localhost:3000/api/v1
```

**⚠️ IMPORTANTE:** 
- El archivo debe estar en codificación **UTF-8** (no UTF-16)
- Si ves caracteres raros, recrea el archivo

---

## 🐛 Errores Comunes y Soluciones

### Error: "ECONNREFUSED" o "Unable to connect to database"

**Causa:** Base de datos no está corriendo

**Solución:**
1. Verifica Docker: `docker compose ps`
2. Si no está corriendo: `docker compose up -d`
3. Espera 10 segundos y verifica de nuevo

---

### Error: "P1000: Authentication failed" o "P1001: Can't reach database server"

**Causa:** Configuración incorrecta en `.env`

**Solución:**
1. Verifica `backend/.env`:
   - Puerto debe ser **5433** (no 5432)
   - Usuario: `postgres`
   - Contraseña: `postgres`
   - Base de datos: `inventory_db`

2. Verifica que Docker esté usando el puerto correcto:
   ```bash
   docker compose ps
   ```
   Debe mostrar: `0.0.0.0:5433->5432/tcp`

---

### Error: "EADDRINUSE: address already in use :::3000"

**Causa:** Puerto 3000 ya está en uso

**Solución:**
1. Encuentra el proceso:
   ```bash
   netstat -ano | findstr ":3000"
   ```
2. Mata el proceso (reemplaza PID con el número que veas):
   ```bash
   taskkill /PID <PID> /F
   ```
3. O cambia el puerto en `backend/.env`:
   ```env
   PORT=3001
   ```

---

### Error: Frontend muestra pantalla en blanco

**Causa:** Error de JavaScript o problema de conexión

**Solución:**
1. Abre la consola del navegador (F12)
2. Revisa la pestaña "Console" para ver errores
3. Revisa la pestaña "Network" para ver peticiones fallidas
4. Busca errores de CORS o conexión al backend

---

### Error: "CORS policy: No 'Access-Control-Allow-Origin'"

**Causa:** Backend no permite peticiones del frontend

**Solución:**
1. Verifica `backend/src/index.ts`:
   ```typescript
   app.use(cors({
     origin: ['http://localhost:5173', 'http://127.0.0.1:5173'],
     credentials: true,
   }));
   ```
2. Reinicia el backend después de cambiar

---

### Error: "Cannot find module" o errores de importación

**Causa:** Dependencias no instaladas

**Solución:**
```bash
# Backend
cd backend
npm install

# Frontend
cd frontend
npm install
```

---

## 📋 Orden de Verificación Recomendado

1. ✅ **Docker** - `docker compose ps`
2. ✅ **Backend** - `netstat -ano | findstr ":3000"`
3. ✅ **Backend Health** - http://localhost:3000/health
4. ✅ **Frontend** - `netstat -ano | findstr ":5173"`
5. ✅ **Frontend en navegador** - http://localhost:5173
6. ✅ **Consola del navegador** - F12 → Console
7. ✅ **Logs del backend** - Terminal donde corre `npm run dev`

---

## 🔧 Comandos Útiles

**Ver todos los procesos Node:**
```bash
Get-Process | Where-Object {$_.ProcessName -eq "node"}
```

**Detener todos los procesos Node:**
```bash
Get-Process | Where-Object {$_.ProcessName -eq "node"} | Stop-Process -Force
```

**Ver logs de Docker:**
```bash
docker compose logs postgres
```

**Reiniciar Docker:**
```bash
docker compose down
docker compose up -d
```

**Limpiar y reinstalar dependencias:**
```bash
# Backend
cd backend
rm -rf node_modules
npm install

# Frontend
cd frontend
rm -rf node_modules
npm install
```

---

## 📞 Si Nada Funciona

1. **Reinicia todo:**
   - Detén Docker: `docker compose down`
   - Detén backend y frontend (Ctrl+C)
   - Inicia Docker: `docker compose up -d`
   - Inicia backend: `cd backend && npm run dev`
   - Inicia frontend: `cd frontend && npm run dev`

2. **Verifica logs:**
   - Backend: Terminal donde corre `npm run dev`
   - Frontend: Terminal donde corre `npm run dev`
   - Navegador: F12 → Console

3. **Revisa archivos de configuración:**
   - `backend/.env`
   - `frontend/.env`
   - `docker-compose.yml`



