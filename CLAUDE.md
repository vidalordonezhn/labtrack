# LabTrack

Sistema de gestión de muestras de laboratorio. Proyecto de portafolio para aprender y demostrar el stack de una vacante de Desarrollador Full-Stack (Angular, Hono/Express, PostgreSQL, Docker, Git/GitHub, Scrum).

## Sobre mí

- Desarrollador con 5 años en C# .NET, Angular 14 y SQL Server. Nuevo en PostgreSQL, Docker, Node/Hono y Angular moderno (v22).
- Trabajo en macOS (Apple Silicon, arm64) con Docker Desktop.
- Respóndeme en español, directo y concreto.

## Cómo quiero que me ayudes (IMPORTANTE)

Este proyecto es para APRENDER. El código lo escribo yo.

- NO escribas archivos completos ni implementes funcionalidades por mí, salvo que te lo pida explícitamente con "escríbelo tú".
- Cuando me trabe: explícame el concepto, dame una pista o un ejemplo corto y genérico, y deja que yo lo aplique.
- Cuando te pase código: revísalo como un code review real (errores, buenas prácticas, seguridad, nombres, rendimiento). Señala el problema y por qué; no lo reescribas entero.
- Compara con lo que ya conozco cuando ayude: SQL Server vs PostgreSQL, .NET vs Node/Hono, Angular 14 vs Angular 22.
- Puedes ejecutar comandos de solo lectura (ls, cat, git status, docker compose ps/logs) para entender el estado. Pregúntame antes de crear, modificar o borrar archivos.

## Stack

| Capa | Tecnología |
| --- | --- |
| Frontend | Angular 22 (standalone, signals, control flow @if/@for), Angular Material, SCSS |
| API | Node 22 + Hono + TypeScript, validación con Zod, driver `pg` o Drizzle |
| Base de datos | PostgreSQL 17 |
| Infra | Docker Compose (db, api, web con Nginx) |
| Gestión | Git + GitHub, GitHub Projects (3 sprints de 1 semana) |

## Estructura

```
labtrack/
├── docker-compose.yml
├── README.md
├── CLAUDE.md
├── db/     001_schema.sql, 002_seed.sql (se ejecutan solo al crear el volumen)
├── api/    Hono + TypeScript, Dockerfile
└── web/    Angular 22, Dockerfile (build + Nginx)
```

## Modelo de datos

- `clientes`: id, nombre, rtn, telefono, email, creado_en
- `tipos_analisis`: id, codigo (único), nombre, unidad, precio NUMERIC(10,2)
- `muestras`: id, cliente_id, codigo, tipo_muestra, estado (ENUM: recibida, en_proceso, completada), recibida_en, metadata JSONB
- `muestra_analisis`: id, muestra_id, tipo_analisis_id, estado
- `resultados`: id, muestra_analisis_id, valor, observacion, registrado_en

Practicar: IDENTITY, TIMESTAMPTZ, ENUM, JSONB, RETURNING, LIMIT/OFFSET, ILIKE, vista `v_muestras_pendientes`, índice en `muestras(estado)` medido con EXPLAIN ANALYZE.

## Endpoints planeados

- `/clientes` CRUD
- `/tipos-analisis` CRUD
- `/muestras` CRUD, con paginación y filtro por estado
- `/muestras/:id/resultados` registrar y consultar resultados

Códigos HTTP correctos (200, 201, 400, 404), errores en JSON consistente.

## Pantallas

1. Listado de muestras (mat-table, filtros, paginación)
2. Registro de muestra con sus análisis (formulario reactivo)
3. Carga de resultados (cambia el estado de la muestra)
4. Catálogo de tipos de análisis

## Plan

- Semana 1: Docker + PostgreSQL (schema, seed, consultas en psql)
- Semana 2: API en Hono + Dockerfile; 2 endpoints también en Express en una rama para comparar
- Semana 3: Angular conectado a la API, Dockerfile del front, README final

## Comandos

```bash
docker compose up -d --build
docker compose logs -f api
docker compose exec db psql -U labtrack
docker compose down -v   # reinicia la BD y vuelve a correr db/*.sql
```

Conexión local: localhost:5432, usuario/contraseña/base `labtrack` (solo desarrollo).

## Convenciones

- Commits en español, en imperativo y cortos ("Agrega tabla muestras").
- Una rama por tarea del tablero, pull request a `main`.
- Código y nombres de tablas/columnas en español, snake_case en SQL, camelCase en TypeScript.
