---
title: "Matriz de herramientas, módulos y responsables"
sidebar_label: "Matriz de herramientas"
description: Matriz de herramientas y versiones aprobadas, catálogo de módulos y asignación de responsabilidades por perfil para el arranque del proyecto.
---

*HT-000 (EDU-8) · entregable del 14/12/2026 · Sprint 1.*

## 1. Matriz de herramientas y versiones

Las versiones exactas se fijan en **`uv.lock`** (Python) y **`package-lock.json`** (Node) y se documentan en el README. Esta matriz registra la herramienta, su uso y el responsable de mantenerla.

| Capa | Herramienta | Uso | Versión | Responsable |
|---|---|---|---|---|
| Frontend | React | Interfaz SPA | Fijada en lockfile | Alfredo / Dilan |
| Frontend | TypeScript | Tipado | Fijada en lockfile | Alfredo / Dilan |
| Frontend | Vite | Build y dev server | Fijada en lockfile | Alfredo / Dilan |
| Frontend | Tailwind CSS | Estilos | Fijada en lockfile | Alfredo / Dilan |
| Frontend | TanStack Query | Estado de servidor | Fijada en lockfile | Alfredo / Dilan |
| Frontend | React Hook Form | Formularios | Fijada en lockfile | Alfredo / Dilan |
| Frontend | Zod | Validación de esquemas | Fijada en lockfile | Alfredo / Dilan |
| Frontend | Recharts | Gráficas del dashboard | Fijada en lockfile | Alfredo / Dilan |
| Backend | Python | Lenguaje | Fijada en `uv.lock` | Andrés / Esteban |
| Backend | uv | Gestor de paquetes | Fijada en `uv.lock` | Andrés / Esteban |
| Backend | FastAPI | API REST | Fijada en `uv.lock` | Andrés / Esteban |
| Backend | Pydantic | Validación | Fijada en `uv.lock` | Andrés / Esteban |
| Backend | SQLAlchemy | ORM y repositorios | Fijada en `uv.lock` | Andrés / Esteban |
| Backend | Alembic | Migraciones | Fijada en `uv.lock` | Andrés / Esteban |
| Datos | PostgreSQL | OLTP 3FN | Fijada en Docker | Camila / Daniel |
| Datos | Snowflake | Analítico futuro (HT-009) | Pendiente ADR | Camila / Daniel |
| Contratos | OpenAPI / Swagger | Contrato REST | Fijada en `uv.lock` | Andrés / Esteban |
| Contratos | Mock compatible OpenAPI | Mocks de frontend | Fijada en lockfile | Alfredo / Dilan |
| Archivos | ReportLab | PDF de boletines | Fijada en `uv.lock` | Andrés / Esteban |
| Archivos | Módulo `csv` | Informes CSV | Biblioteca estándar | Andrés / Esteban |
| Calidad | Ruff | Lint y formato Python | Fijada en `uv.lock` | Andrés / Esteban |
| Calidad | ESLint | Lint TypeScript/React | Fijada en lockfile | Alfredo / Dilan |
| Calidad | Prettier | Formato TS/React | Fijada en lockfile | Alfredo / Dilan |
| Pruebas | pytest | Pruebas backend | Fijada en `uv.lock` | Equipo |
| Pruebas | Vitest | Pruebas frontend | Fijada en lockfile | Equipo |
| Pruebas | Playwright | E2E | Fijada en lockfile | Equipo |
| Entorno | Docker + Docker Compose | Entorno local | Fijada en Compose | SM / DevOps |
| CI | GitHub Actions | Integración continua | Configurable | SM / DevOps |
| Diseño | Figma | Wireframes y prototipo | — | Alfredo / Dilan |
| Diseño | Google Stitch | Exploración de UI | — | Alfredo / Dilan |
| Nube | AWS (cuenta trial) | Despliegue (HT-008) | Por validar | SM / DevOps |
| IA | OpenRouter | Proveedor del asistente | — | Equipo |
| Desarrollo | Graphify (`graphifyy`) | Grafo de conocimiento del repo (`graphify-out/`); consultas `query/path/explain/def` | Fijada en `uv.lock` (dev) | Equipo |
| Documentación | Docusaurus | Portal documental | 3.10.2 | PO / SM |

## 2. Catálogo de módulos y responsables

Los responsables son por **perfil**, no una asignación nominal definitiva. El dueño primario y el secundario se confirman en Jira (Jira mantiene responsables y sprints).

| Módulo | Frontend | Backend | Datos / QA | Prioridad |
|---|---|---|---|---|
| Identidad y autenticación | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Institución y branding | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Usuarios, roles y permisos | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Estudiantes y matrículas | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Estructura académica | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Asignaciones y sesiones | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Asistencia | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Calificaciones | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Cierre y reapertura | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Dashboard e indicadores | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Informes CSV | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Boletines PDF | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Auditoría | — | Andrés / Esteban | Camila / Daniel | Must |
| Asistente IA (Eddi) | Alfredo / Dilan | Andrés / Esteban | Camila / Daniel | Must |
| Seguridad transversal | — | Andrés / Esteban | Camila / Daniel | Must |
| Despliegue y operación | — | Andrés / Esteban | SM / DevOps | Must |

## 3. Roles del equipo

| Perfil | Integrantes |
|---|---|
| Frontend | Alfredo y Dilan |
| Backend | Andrés y Esteban |
| Base de datos y estrategia comercial | Camila y Daniel *(confirmar nombre en Jira)* |
| PO / SM / PM | Por confirmar en Planning 1 (respuesta del cuestionario: «YO + Subordinación») |

**Reglas de continuidad:** cada módulo tiene un **dueño secundario** y **revisión cruzada**. Nadie aprueba su propio PR.

## 4. Política de versiones

- Toda dependencia se fija en **lockfile**; no se instala una versión distinta sin actualizar el lockfile y el README.
- El CI valida lint, pruebas y build con las versiones fijadas.
- Las actualizaciones de versión se registran en el PR y, si afectan arquitectura, datos o seguridad, requieren **ADR**.
- Python se gestiona con **`uv`**; Node con el gestor que fije el repositorio (documentado en el README).

## Referencias

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [ADR-001 · Arquitectura](/docs/arranque/adr-001-arquitectura/)
- [ADR-002 · Base de datos](/docs/arranque/adr-002-base-datos/)
- [Tecnologías propuestas](/docs/plan/tecnologias/)
