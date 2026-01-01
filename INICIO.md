# 🚀 Cómo Ejecutar el Proyecto

## Requisitos Previos

1. **Docker Desktop** debe estar corriendo
2. **Node.js** instalado (versión 16 o superior)
3. **npm** instalado

## Pasos para Iniciar el Proyecto

### 1. Iniciar la Base de Datos (PostgreSQL con Docker)

Abre una terminal en la raíz del proyecto y ejecuta:

```bash
docker compose up -d
```

Esto iniciará PostgreSQL en el puerto 5433.

**Verificar que esté corriendo:**
```bash
docker compose ps
```

Deberías ver el contenedor `inventory_postgres` con estado "Up".

---

### 2. Iniciar el Backend (Servidor API)

Abre una **nueva terminal** y ejecuta:

```bash
cd backend
npm install
npm run dev
```

El servidor debería iniciar en: **http://localhost:3000**

**Verificar que esté corriendo:**
- Deberías ver: `🚀 Server running on http://localhost:3000`
- Puedes probar: http://localhost:3000/health

---

### 3. Iniciar el Frontend (Aplicación React)

Abre **otra terminal nueva** y ejecuta:

```bash
cd frontend
npm install
npm run dev
```

El frontend debería iniciar en: **http://localhost:5173**

**Verificar que esté corriendo:**
- Deberías ver: `Local: http://localhost:5173`
- Abre tu navegador en: http://localhost:5173

---

## 📋 Resumen de Comandos

### Terminal 1 - Base de Datos:
```bash
docker compose up -d
```

### Terminal 2 - Backend:
```bash
cd backend
npm run dev
```

### Terminal 3 - Frontend:
```bash
cd frontend
npm run dev
```

---

## 🔑 Credenciales de Acceso

Una vez que el frontend esté corriendo, puedes iniciar sesión con:

**Administrador:**
- Usuario: `admin`
- Contraseña: `Admin123!`

**Supervisor:**
- Usuario: `supervisor`
- Contraseña: `Supervisor123!`

**Operador:**
- Usuario: `operator`
- Contraseña: `Operator123!`

---

## 🛑 Detener el Proyecto

### Detener Frontend y Backend:
- Presiona `Ctrl + C` en las terminales donde están corriendo

### Detener la Base de Datos:
```bash
docker compose down
```

---

## ⚠️ Solución de Problemas

### Si el backend no inicia:
1. Verifica que PostgreSQL esté corriendo: `docker compose ps`
2. Verifica el archivo `.env` en `backend/.env`:
   ```
   DATABASE_URL="postgresql://postgres:postgres@localhost:5433/inventory_db?schema=public"
   JWT_SECRET="your-super-secret-jwt-key-change-in-production-minimum-32-characters"
   PORT=3000
   ```

### Si el frontend no inicia:
1. Verifica que el backend esté corriendo en el puerto 3000
2. Verifica el archivo `.env` en `frontend/.env`:
   ```
   VITE_API_BASE_URL=http://localhost:3000/api/v1
   ```

### Si hay errores de conexión:
1. Abre la consola del navegador (F12)
2. Revisa los mensajes de error en la pestaña "Console"
3. Revisa las peticiones en la pestaña "Network"

---

## 📝 Notas Importantes

- **No cierres las terminales** mientras el proyecto esté corriendo
- El backend debe estar corriendo **antes** de usar el frontend
- Si cambias código, el servidor se recargará automáticamente (hot reload)



