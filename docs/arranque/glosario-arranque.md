---
title: "Glosario del arranque"
sidebar_label: "Glosario del arranque"
description: Definiciones nuevas aprobadas en HT-000 para uv, Swagger/OpenAPI, Snowflake, AWS, Google Stitch, OpenRouter y las herramientas del stack.
---

*HT-000 (EDU-8) · entregable del 14/12/2026 · complementa el glosario general del proyecto.*

## 1. Definiciones nuevas aprobadas

| Término | Definición | Uso en EduCentral |
|---|---|---|
| **uv** | Gestor de paquetes y entornos de Python, escrito en Rust, que reemplaza a pip/poetry con resolución y bloqueo de dependencias. | Gestiona las dependencias del backend y fija versiones en `uv.lock`. |
| **Swagger / OpenAPI** | OpenAPI es el estándar para describir APIs REST; Swagger es el conjunto de herramientas que lo visualiza y prueba. | Documenta el contrato `/api/v1`, habilita mocks y permite generar tipos. |
| **Snowflake** | Plataforma de datos en la nube orientada a almacén analítico (OLAP), separada del OLTP. | Almacén analítico futuro (HT-009 / EDU-41); **no** en el MVP. |
| **AWS** | Amazon Web Services, proveedor de nube con cómputo, base de datos, almacenamiento y red. | Despliegue del MVP con cuenta trial, pendiente de validación (HT-008). |
| **Google Stitch** | Herramienta de Google para explorar y generar interfaces de usuario a partir de descripciones. | Exploración de UI complementaria a Figma. |
| **OpenRouter** | Plataforma que expone múltiples modelos de lenguaje mediante una API compatible con Chat Completions. | Proveedor del asistente IA del producto (EDU-35) y del chat del manual. |

## 2. Stack y herramientas

| Término | Definición |
|---|---|
| **React** | Biblioteca de JavaScript para construir interfaces por componentes. |
| **TypeScript** | Superconjunto de JavaScript con tipado estático. |
| **Vite** | Herramienta de desarrollo y empaquetado rápida para frontend. |
| **Tailwind CSS** | Framework de utilidades CSS para construir interfaces. |
| **TanStack Query** | Biblioteca para manejar estado de servidor, caché y sincronización de datos. |
| **React Hook Form** | Biblioteca de formularios con validación y bajo reprocesamiento. |
| **Zod** | Biblioteca de validación y esquemas tipados en TypeScript. |
| **Recharts** | Biblioteca de gráficas para React. |
| **FastAPI** | Framework de Python para APIs REST con validación y OpenAPI automático. |
| **Pydantic** | Biblioteca de validación de datos y modelos en Python. |
| **SQLAlchemy** | ORM y kit de acceso a bases de datos para Python. |
| **Alembic** | Herramienta de migraciones de esquema para SQLAlchemy. |
| **PostgreSQL** | Base de datos relacional usada como OLTP. |
| **ReportLab** | Biblioteca de Python para generar PDF. |
| **Ruff** | Linter y formateador rápido para Python. |
| **ESLint** | Linter para JavaScript/TypeScript. |
| **Prettier** | Formateador de código para frontend. |
| **pytest** | Framework de pruebas para Python. |
| **Vitest** | Framework de pruebas para frontend. |
| **Playwright** | Herramienta de pruebas E2E en navegador. |
| **Docker / Docker Compose** | Contenedores y orquestación local de servicios. |
| **GitHub Actions** | Servicio de CI/CD de GitHub. |
| **Figma** | Herramienta de diseño de interfaces y prototipos. |

## 3. Conceptos de arquitectura y datos

| Término | Definición |
|---|---|
| **Layered Architecture** | Arquitectura por capas (routers, servicios, dominio, repositorios, modelos). |
| **Monolito modular** | Una sola aplicación desplegable, organizada en módulos con límites claros. |
| **ADR** | Architecture Decision Record: registro de una decisión de arquitectura con contexto y consecuencias. |
| **OLTP** | Procesamiento transaccional en línea; base operativa del producto. |
| **OLAP** | Procesamiento analítico en línea; consultas agregadas sobre un almacén. |
| **3FN** | Tercera forma normal: reduce redundancia y anomalías en el modelo relacional. |
| **PK / FK** | Clave primaria / clave foránea. |
| **UNIQUE** | Restricción que impide duplicados en una combinación de columnas. |
| **RLS** | Row Level Security de PostgreSQL: control de acceso por fila. **Habilitado** como defensa en profundidad (14/12/2026); no sustituye la autorización de aplicación. |
| **UUID** | Identificador único universal; alternativa a las claves autoincrementales. |
| **ISO 8601** | Estándar de representación de fechas y horas. |
| **UTC** | Tiempo universal coordinado; base de almacenamiento de fechas. |
| **`snake_case`** | Convención de nombres con minúsculas y guiones bajos. |
| **Idempotencia** | Propiedad por la que repetir una operación no duplica su efecto. |
| **Seed** | Carga inicial de datos sintéticos para demo y pruebas. |

## 4. Proceso y seguridad

| Término | Definición |
|---|---|
| **DoR** | Definition of Ready: condiciones para que una historia entre a un sprint. |
| **DoD** | Definition of Done: condiciones para cerrar una historia. |
| **WIP** | Work In Progress: límite de tareas activas por persona. |
| **Given–When–Then** | Formato de criterios de aceptación (dado–cuando–entonces). |
| **SP** | Story Points: unidad relativa de estimación. |
| **Conventional Commits** | Convención de mensajes de commit con tipo y alcance. |
| **GitHub Flow** | Flujo de ramas cortas sobre `main` protegida. |
| **Argon2id** | Algoritmo de hash de contraseñas recomendado. |
| **CSRF** | Cross-Site Request Forgery: ataque que se mitiga con token en escrituras. |
| **CORS** | Política de intercambio de recursos entre orígenes. |
| **IDOR** | Insecure Direct Object Reference: acceso indebido a recursos por identificador. |
| **CSV injection** | Inyección de fórmulas en exportaciones CSV. |

## Referencias

- [Estándares y acuerdos de trabajo](/docs/arranque/estandares/)
- [Glosario del proyecto](/docs/glosario/contexto/)
- [Documentación oficial](/docs/oficial/)
