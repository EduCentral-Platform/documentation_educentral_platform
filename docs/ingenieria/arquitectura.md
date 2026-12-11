---
title: "9. Arquitectura y tecnologías"
sidebar_label: "Arquitectura y tecnologías"
---

*Documento maestro v1.0 · propuesta del 10/12/2026 · 9*

La planificación del 11 de diciembre concreta seis perfiles y el seguimiento en Jira. Consulta el [calendario propuesto](/docs/plan/capacidad/) y el [índice de actividades](/docs/plan/actividades/) para relacionar estas propuestas con los sprints.

## 9.1 Decisión de arquitectura

Se propone **Layered Architecture (arquitectura por capas) con monolito modular**. Cumple una de las opciones permitidas por RIWI (p. 9). Reduce tiempo de integración y operación frente a microservicios, pero separa presentación, aplicación, dominio y persistencia. No se requiere Kubernetes, data warehouse o microservicios para el alcance actual.

```mermaid
flowchart TB
    U[Usuarios web móvil y escritorio] --> F[React SPA]
    F -->|HTTPS REST JSON| A[FastAPI: routers y dependencias]
    A --> S[Servicios de aplicación]
    S --> D[Reglas de dominio y autorización]
    S --> R[Repositorios SQLAlchemy]
    R --> P[(PostgreSQL)]
    S --> B[Generador PDF y CSV]
    S --> L[Auditoría]
    L --> P
    S -. módulo opcional .-> I[Adaptador IA con datos permitidos]
```

## 9.2 Stack recomendado

| Capa | Tecnología | Justificación | Alternativa |
|---|---|---|---|
| Frontend | React + TypeScript + Vite | SPA responsive, componentes y tipos compartidos con contratos | Vue si el equipo domina más |
| UI | Tailwind CSS + componentes accesibles propios | Consistencia visual y rapidez | CSS Modules |
| Estado de servidor | TanStack Query | Cache, errores, invalidación de indicadores | fetch encapsulado |
| Formularios | React Hook Form + Zod | Validación y experiencia de usuario | Formularios nativos |
| Gráficas | Recharts | Dashboard con visualizaciones simples | Chart.js |
| Backend | Python + FastAPI | API tipada, validación y OpenAPI | Django REST Framework |
| Validación | Pydantic | Esquemas de entrada/salida | Validación manual no preferida |
| ORM | SQLAlchemy | Consultas, transacciones y separación de repositorios | ORM de Django |
| Migraciones | Alembic | Versionado del esquema | Migraciones propias del framework |
| Base de datos | PostgreSQL | Relaciones, restricciones, transacciones, agregaciones SQL | MySQL |
| Identidad | Argon2id para hash de contraseñas; sesión opaca server-side | Revocación inmediata y permisos actualizados | Proveedor OIDC si ya se domina |
| PDF | ReportLab | Generación server-side sin navegador pesado | WeasyPrint según dependencias |
| CSV | Módulo csv de Python | Importación/exportación sin dependencia innecesaria | pandas para procesamiento posterior |
| IA opcional | API LLM mediante interfaz de proveedor | Consultas acotadas con contexto autorizado | Otro proveedor aprobado, o ayuda sin IA claramente etiquetada |
| Testing | pytest, Vitest, Playwright | Pruebas de dominio, API, UI y extremo a extremo | Herramientas equivalentes dominadas |
| Calidad | Ruff, ESLint, Prettier | Estilo y controles reproducibles | Configuración equivalente |
| Contenedores | Docker y Docker Compose local | Entorno reproducible | Instalación directa documentada |
| Repositorio/CI | GitHub + GitHub Actions | PR, pruebas y automatización | GitLab CI |
| Gestión | GitHub Projects | Vinculación de historias, issues y PR sin duplicar herramientas | Jira o Trello |
| Diseño | Figma | Wireframes, componentes y prototipo responsive | Miro/Draw.io |
| Cloud | Un servicio PaaS de contenedores (p. ej. Render) + PostgreSQL gestionado; servir SPA compilada desde el mismo origen para el MVP | Simplifica cookies, HTTPS y despliegue | Railway u otro PaaS aprobado |
| Observabilidad | Logging estructurado y healthcheck | Diagnóstico y evidencia de estabilidad | Servicio de monitorización posterior |

**Decisión pendiente:** confirmar tecnologías realmente dominadas por el equipo, proveedor cloud, disponibilidad, cuotas, costos y versiones al inicio. No se presupone que los proveedores tengan planes gratuitos adecuados. Fijar versiones en lockfiles y documentar en README. Evitar introducir dependencias no comprendidas solo por moda.

## 9.3 Estructura del repositorio

```text
educentral-os/
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   ├── core/           # configuración, seguridad, errores
│   │   ├── api/v1/         # routers y dependencias
│   │   ├── schemas/        # DTOs Pydantic
│   │   ├── services/       # casos de uso y transacciones
│   │   ├── domain/         # políticas, cálculos, entidades de negocio
│   │   ├── repositories/  # acceso a datos con scope
│   │   ├── models/        # modelos ORM
│   │   ├── db/            # conexión y sesión
│   │   └── integrations/  # PDF, CSV, IA opcional
│   ├── migrations/
│   ├── tests/
│   └── pyproject.toml
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   ├── features/      # auth, students, attendance, grades, reports
│   │   ├── components/
│   │   ├── api/
│   │   └── types/
│   ├── package.json
│   └── package-lock.json
├── docs/
│   ├── adr/
│   ├── product/
│   ├── scrum/
│   ├── testing/
│   ├── ai-usage/
│   └── diagrams/
├── .github/workflows/ci.yml
├── Dockerfile
├── compose.yaml
├── .env.example
├── .gitignore
└── README.md
```

Los routers no contienen reglas de cálculo o autorización complejas. Servicios orquestan transacciones; el dominio aplica reglas; repositorios encapsulan consultas y reciben el scope autenticado. La base de datos refuerza invariantes con restricciones. Cada módulo debe poder probarse aisladamente. La estructura es propuesta, no repositorio creado.
