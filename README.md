# Inventory Management System

Sistema completo de gestión de inventario con Frontend (React + TypeScript) y Backend (Node.js + Express + Prisma).

## Requisitos Previos

- Node.js 18+
- Docker y Docker Compose
- npm o yarn

## Instalación y Configuración

### 1. Iniciar PostgreSQL con Docker

```bash
docker compose up -d
```

Verifica que el contenedor esté corriendo:
```bash
docker ps
```

### 2. Configurar Backend

```bash
cd backend
npm install
```

Crear archivo `.env` en `backend/`:
```
DATABASE_URL="postgresql://postgres:postgres@localhost:5432/inventory_db?schema=public"
JWT_SECRET="your-super-secret-jwt-key-change-in-production"
PORT=3000
```

Ejecutar migraciones y seed:
```bash
npx prisma migrate dev --name init
npx prisma db seed
```

Iniciar servidor de desarrollo:
```bash
npm run dev
```

El backend estará disponible en `http://localhost:3000`

### 3. Configurar Frontend

```bash
cd frontend
npm install
```

Crear archivo `.env` en `frontend/`:
```
VITE_API_BASE_URL=http://localhost:3000/api/v1
```

Iniciar servidor de desarrollo:
```bash
npm run dev
```

El frontend estará disponible en `http://localhost:5173`

## Credenciales de Demo

- **Usuario:** admin
- **Email:** admin@demo.com
- **Contraseña:** Admin123!
- **Rol:** admin

## Estructura del Proyecto

```
inventory-system/
├── frontend/          # React + TypeScript + Vite
├── backend/           # Node.js + Express + Prisma
├── docker-compose.yml # Configuración PostgreSQL
└── README.md
```

## Scripts Disponibles

### Backend
- `npm run dev` - Inicia servidor en modo desarrollo
- `npm run build` - Compila TypeScript
- `npm run start` - Inicia servidor en producción
- `npx prisma studio` - Abre Prisma Studio para ver datos

### Frontend
- `npm run dev` - Inicia servidor de desarrollo
- `npm run build` - Compila para producción
- `npm run preview` - Preview de build de producción



