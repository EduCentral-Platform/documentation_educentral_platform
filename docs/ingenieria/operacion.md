---
title: "15. Git, despliegue y operación"
sidebar_label: "Git y despliegue"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 15*

## 15.1 GitHub Flow

`main` protegida, ramas cortas `feat/HU-009-attendance`, `fix/BUG-001`, `docs/ADR-001`. Cada integrante realiza commits propios, PR con issue asociado y revisión por otro integrante. Commits descriptivos (ej.: `feat(attendance): validate session scope`). No commits masivos de todo el equipo bajo una sola cuenta. CI ejecuta lint y pruebas; merge cuando esté verde. Documentar excepciones y no hacer cambios posteriores al corte oficial.

Plantilla PR: objetivo, HU/issue, cambios, pruebas, capturas si aplica, impacto de seguridad y migraciones, checklist DoD. Tag de release `v0.1.0-demo` y SHA de commit entregado.

## 15.2 Entorno local reproducible {#entorno-local}

EDU-12 / HT-002 configuró Docker Compose, los lockfiles de Python y Node y los controles de GitHub Actions. Desde la raíz del [repositorio de código](https://github.com/EduCentral-Platform/educentral-platform), prepara el archivo de entorno:

```bash
test -f .env || cp .env.example .env
```

Configura `POSTGRES_PASSWORD` antes de inicializar la base. Con Docker en ejecución y Compose v2, levanta PostgreSQL, FastAPI y Vite:

```bash
docker compose up --build --wait
docker compose ps
curl --fail http://127.0.0.1:8000/api/v1/health
```

El mismo arranque está disponible como `make docker-up` y el apagado como `make docker-down`.

La API aplica Alembic al arrancar. Vite responde en el puerto 5173 y Swagger en `/docs` del puerto 8000. `docker compose down` detiene los servicios y conserva el volumen de PostgreSQL. El [README del código](https://github.com/EduCentral-Platform/educentral-platform/blob/main/README.md) contiene los comandos de trabajo y validación. [Evidencia local de HT-004](/docs/ingenieria/pruebas/#ht-004).

Variables propuestas: `DATABASE_URL`, `APP_ENV`, `SESSION_SECRET` (si la implementación lo utiliza), `SESSION_TTL_MINUTES`, `ALLOWED_ORIGINS` (si aplica), `MAX_UPLOAD_BYTES`, y `AI_API_KEY`, `AI_MODEL` y `AI_PROVIDER` **obligatorios para el asistente** (OpenRouter). Validar valores obligatorios al iniciar. No hay código, comandos de aprovisionamiento ni secretos reales en este documento.

## 15.3 Despliegue cloud {#153-despliegue-cloud}

1. Confirmar presupuesto, proveedor, región, capacidad y si existen suspensiones por inactividad. Crear cuenta/proyecto institucional del equipo.
2. Aprovisionar PostgreSQL gestionado con credenciales restringidas, red/TLS adecuados y respaldos definidos.
3. Construir imagen multi-stage: compilar frontend, copiar estáticos y ejecutar API con servidor ASGI; rutas SPA excluyen `/api` y healthcheck.
4. Configurar variables secretas en cloud, HTTPS y URL pública. Mantener datos únicamente sintéticos.
5. Ejecutar migraciones de manera controlada una vez por release, no en paralelo en múltiples réplicas; cargar seed demo por comando explícito e idempotente.
6. Desplegar desde `main` revisada, comprobar `/api/v1/health`, login, permisos, registro, informe y boletín.
7. Probar desde red externa y dispositivo móvil, no solo desde LAN; confirmar persistencia tras reinicio y restauración de respaldo.
8. Registrar URL, SHA, versión, logs sanitizados y evidencia. Congelar despliegue antes del corte; desactivar auto-deploy posterior si corresponde.

No usar túneles a máquinas locales; el PDF de RIWI lo prohíbe. El proveedor exacto, la URL, costos reales y resultados de pruebas quedan pendientes. Para almacenamiento de boletines, usar volumen persistente privado u objeto privado; si el PaaS solo ofrece disco efímero, guardar archivos PDF demo en DB con tamaño limitado como solución temporal justificada o usar almacenamiento de objetos. Nunca confiar en filesystem efímero para versiones documentales.
