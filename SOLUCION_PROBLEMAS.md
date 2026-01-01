# 🔧 Solución de Problemas - Frontend sin Funcionalidad

## Problema: Frontend carga pero no funciona (sin datos, login no funciona)

### Diagnóstico Rápido

1. **Abre la consola del navegador (F12)**
2. **Revisa los mensajes en la pestaña "Console"**
3. **Busca estos mensajes:**

   - ✅ `🔗 API Base URL: http://localhost:3000/api/v1` - La URL está configurada
   - ✅ `🚀 Iniciando aplicación...` - La app se está iniciando
   - ❌ `API Error:` - Hay errores de conexión
   - ❌ `No se pudo conectar con el servidor` - Backend no responde

### Soluciones por Tipo de Error

#### Error: "No se pudo conectar con el servidor"

**Causa:** El backend no está corriendo o no es accesible

**Solución:**
1. Verifica que el backend esté corriendo:
   ```bash
   netstat -ano | findstr ":3000"
   ```
   Debe mostrar: `LISTENING`

2. Si NO está corriendo:
   ```bash
   cd backend
   npm run dev
   ```

3. Prueba el backend directamente:
   - Abre: http://localhost:3000/health
   - Debe mostrar: `{"status":"ok"}`

---

#### Error: "CORS policy" o "Access-Control-Allow-Origin"

**Causa:** El backend no permite peticiones del frontend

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

#### Error: "401 Unauthorized" o "No token provided"

**Causa:** 
- No estás logueado
- El token expiró
- El token no se está enviando correctamente

**Solución:**
1. Intenta hacer login de nuevo
2. Si el login falla, revisa:
   - Usuario: `admin`
   - Contraseña: `Admin123!`
3. Revisa la consola para ver el error específico del login

---

#### Error: "Network Error" o "ECONNREFUSED"

**Causa:** No hay conexión con el backend

**Solución:**
1. Verifica que el backend esté corriendo
2. Verifica la URL en `frontend/.env`:
   ```
   VITE_API_BASE_URL=http://localhost:3000/api/v1
   ```
3. Reinicia el frontend después de cambiar `.env`

---

#### Los datos no se cargan (pantalla en blanco o sin datos)

**Causa:** Las peticiones API están fallando silenciosamente

**Solución:**
1. Abre la consola del navegador (F12)
2. Ve a la pestaña "Network"
3. Intenta cargar una página (ej: Dashboard)
4. Busca peticiones en rojo (fallidas)
5. Haz clic en la petición fallida y revisa:
   - **Status:** ¿Qué código de error muestra?
   - **Response:** ¿Qué mensaje de error tiene?

---

## Pasos de Verificación Completos

### 1. Verificar Backend
```bash
# Terminal donde corre el backend
cd backend
npm run dev
```

**Deberías ver:**
```
🚀 Server running on http://localhost:3000
📊 Health check: http://localhost:3000/health
🔗 API Base URL: http://localhost:3000/api/v1
```

**Si ves errores:**
- `ECONNREFUSED` → Docker no está corriendo
- `P1000` o `P1001` → Error de base de datos, verifica `.env`

### 2. Verificar Frontend
```bash
# Terminal donde corre el frontend
cd frontend
npm run dev
```

**Deberías ver:**
```
  VITE v5.x.x  ready in xxx ms

  ➜  Local:   http://localhost:5173/
  ➜  Network: use --host to expose
```

### 3. Probar Login

1. Abre: http://localhost:5173
2. Abre la consola (F12)
3. Intenta hacer login con:
   - Usuario: `admin`
   - Contraseña: `Admin123!`

**En la consola deberías ver:**
```
🔗 API Base URL: http://localhost:3000/api/v1
🔐 Intentando login...
✓ Login exitoso
```

**Si ves errores:**
- Revisa el mensaje de error específico
- Verifica que el backend esté respondiendo

### 4. Verificar Datos

Después del login, deberías ver el Dashboard con:
- Tarjetas con estadísticas (Productos, Categorías, etc.)
- Gráficos
- Tabla de movimientos recientes

**Si no ves datos:**
1. Abre la consola (F12)
2. Ve a la pestaña "Network"
3. Busca peticiones a `/api/v1/...`
4. Revisa cuáles están fallando

---

## Comandos de Diagnóstico

### Verificar que todo esté corriendo:
```bash
# Docker
docker compose ps

# Backend
netstat -ano | findstr ":3000"

# Frontend
netstat -ano | findstr ":5173"
```

### Probar el backend directamente:
```bash
# Health check
curl http://localhost:3000/health

# Login (desde PowerShell)
$body = '{"usernameOrEmail":"admin","password":"Admin123!"}'
Invoke-WebRequest -Uri "http://localhost:3000/api/v1/auth/login" -Method POST -Body $body -ContentType "application/json"
```

---

## Si Nada Funciona

1. **Reinicia todo:**
   ```bash
   # Detén todo (Ctrl+C en las terminales)
   # Detén Docker
   docker compose down
   
   # Inicia Docker
   docker compose up -d
   
   # Espera 10 segundos
   
   # Inicia Backend
   cd backend
   npm run dev
   
   # En otra terminal, inicia Frontend
   cd frontend
   npm run dev
   ```

2. **Limpia el navegador:**
   - Limpia el localStorage: F12 → Application → Local Storage → Clear
   - Recarga la página (Ctrl+F5)

3. **Verifica los logs:**
   - Backend: Terminal donde corre `npm run dev`
   - Frontend: Terminal donde corre `npm run dev`
   - Navegador: F12 → Console

---

## Mensajes de Log Útiles

El sistema ahora muestra estos mensajes en la consola:

- `🔗 API Base URL:` - Confirma la URL del API
- `🔐 Intentando login...` - Login iniciado
- `✓ Login exitoso` - Login funcionó
- `✗ Error en login:` - Login falló (con detalles)
- `📊 Cargando datos del dashboard...` - Cargando datos
- `✓ Datos cargados:` - Datos cargados exitosamente
- `✗ Error loading dashboard data:` - Error al cargar datos

**Si ves estos mensajes, sabrás exactamente dónde está el problema.**



