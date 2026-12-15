---
title: "Estándares y acuerdos de trabajo"
sidebar_label: "Estándares"
description: Reglas de trabajo, DoR/DoD, Git, PR y revisión, nomenclatura, calidad de código, herramientas y versiones, módulos, API, fechas, zona horaria, identificadores, nulos, seguridad, pruebas y despliegue.
---

*HT-000 (EDU-8) · aprobado en el cuestionario de arranque del 14/12/2026 · Sprint 1.*

Documento normativo del proyecto. Toda historia debe respetar estas reglas. Si una historia necesita una excepción, se registra la alternativa y se decide en Daily o Planning; los cambios que afectan arquitectura, datos o seguridad requieren **ADR**.

## 1. Gobernanza y aprobación

| Regla | Acuerdo |
|---|---|
| Voto | PO decide valor y alcance; Developers deciden técnica; SM facilita. |
| Registro oficial | Este documento + ADR en el repositorio + comentario en EDU-8. |
| Preguntas bloqueantes | Cerradas antes del Sprint Planning 2 (18 dic. 2026). |
| Desacuerdos | Se registra la alternativa y se decide en Daily o Planning; el PO desempata en valor y el equipo en técnica. |
| Cambios posteriores | ADR si afecta arquitectura, datos o seguridad; nota de cambio en el resto. |
| Cambios de alcance | Solo el PO, con registro de impacto y revisión de requisitos RIWI. |
| Actualización documental | Sigue la «Guía de actualización documental» del `README.md` del repo: una sola fuente de verdad por tema (los demás módulos solo enlazan), plantilla de PR, `npm run build` en verde y evidencia enlazada en la historia. |

## 2. Reglas de equipo y Scrum

- **Horario:** 08:00–14:00, lunes a viernes, `America/Bogota`, sujeto a disponibilidad del equipo.
- **No se trabaja** el 24 ni el 31 de diciembre.
- **Ceremonias:** según el roadmap (Daily 08:00, 15 min).
- **Flujo Jira:** Backlog → Ready → In Progress → Review → Testing → Done.
- **WIP:** una tarea activa por persona.
- **Etiquetas y campos:** `must`, `should`, `frontend`, `backend`, `qa`, `risk`, `needs-refinement`; SP, sprint y responsable.
- **Actas:** plantilla en Confluence.
- **Herramienta:** solo **Jira**; no se usa GitHub Projects.
- **Continuidad:** cada módulo tiene dueño secundario y revisión cruzada.
- **Glosario y contexto IA:** cada integrante aporta; el SM coordina.

## 3. Definition of Ready (DoR)

Una historia entra a un sprint cuando cumple:

- [ ] Valor de negocio y actor identificados.
- [ ] Alcance delimitado.
- [ ] Criterios de aceptación **comprobables**.
- [ ] Dependencias conocidas.
- [ ] Datos de prueba (sintéticos) definidos.
- [ ] Diseño y contrato de API acordados.
- [ ] Estimada en SP.
- [ ] Para historias críticas: criterios **Given–When–Then** (HU-009, HU-014, HU-017).

## 4. Definition of Done (DoD)

Una historia se cierra cuando:

- [ ] Criterios de aceptación verificados.
- [ ] Integración frontend + backend funcionando.
- [ ] Permisos y errores probados.
- [ ] PR revisado y aprobado.
- [ ] CI en verde (lint, pruebas y build).
- [ ] Documentación y migración al día.
- [ ] Probado en ambiente compartido.
- [ ] Evidencia enlazada: **PR + captura/log sanitizado + caso de prueba**.
- [ ] Aceptada por el PO.

## 5. Git, ramas, commits y PR

| Tema | Regla |
|---|---|
| Repositorio | Organización **EduCentral-Platform**; repositorio del proyecto ya creado. |
| Estructura | **Monorepo**. |
| Flujo | **GitHub Flow** con `main` protegida y ramas cortas. |
| Ramas | `feat/EDU-23-attendance`, `fix/BUG-001`, `docs/ADR-001`. |
| Commits | **Conventional Commits** con clave EDU; en inglés. |
| PR | Descripción en español. |
| Aprobaciones | **1 aprobación de otra persona**. |
| Merge | Preservando la autoría individual (sin squash que la borre). |
| Revisión de migraciones/seguridad | Backend/arquitectura y datos. |
| Autoría | Cada persona commitea lo suyo; revisión cruzada. |
| Tags | `v0.1.0-demo`, con SHA registrado. |
| Congelación | El día anterior al corte, con **auto-deploy desactivado**. |

Plantilla de PR y checklist DoD: [Checklist DoD y plantilla de PR](/docs/arranque/checklist-dod-pr/).

## 6. Nomenclatura

| Ámbito | Convención |
|---|---|
| Ramas | `feat/EDU-<id>-<slug>`, `fix/BUG-<id>`, `docs/<slug>`. |
| Commits | `tipo(EDU-<id>): descripción` en inglés (Conventional Commits). |
| Tablas y columnas SQL | `snake_case`, tablas en **plural**, en inglés. |
| JSON de la API | **`snake_case`**. |
| Identificadores de dominio | `institution_id`, `student_id`, `enrollment_id`, etc. |
| Archivos de código | `snake_case` en Python; componentes React en `PascalCase`. |
| Estados | Texto en minúsculas con `CHECK` o enum (por ejemplo `present`, `absent`). |

## 7. Calidad de código

| Lenguaje | Herramienta | Regla |
|---|---|---|
| Python | **Ruff** | Lint y formato; CI falla ante errores. |
| TypeScript/React | **ESLint + Prettier** | Lint y formato; CI falla ante errores. |
| Estilo general | **`.editorconfig`** | Configuración compartida de editor. |
| Longitud de línea | **100 caracteres**. |
| Hooks | `pre-commit` opcional (lint y formato). |
| CI | **GitHub Actions** ejecuta lint, pruebas y build. |

Las reglas de lint son **estrictas desde el día 1**.

## 8. Herramientas y versiones

Las versiones exactas se **fijan en lockfiles** (`uv.lock`, `package-lock.json`) y se documentan en el README. No se usa una versión distinta a la fijada sin actualizar el lockfile y el README.

| Capa | Herramientas aprobadas |
|---|---|
| Frontend | React, TypeScript, Vite, Tailwind CSS, TanStack Query, React Hook Form, Zod, Recharts. |
| Backend | Python, `uv`, FastAPI, Pydantic, SQLAlchemy, Alembic. |
| Datos | PostgreSQL (OLTP), Snowflake (analítico futuro). |
| Contratos | OpenAPI/Swagger; mocks compatibles con OpenAPI. |
| Archivos | ReportLab (PDF) y módulo `csv`. |
| Pruebas | pytest, Vitest, Playwright. |
| Calidad | Ruff, ESLint, Prettier. |
| Entorno | Docker y Docker Compose. |
| CI | GitHub Actions. |
| Diseño | Figma y Google Stitch. |
| Nube | AWS (cuenta trial, pendiente HT-008). |
| IA | OpenRouter. |
| Grafo del código | **Graphify** (`graphifyy`, dev): grafo AST versionado en `graphify-out/`; se regenera con `make graph` tras cambios de código. Ver [Graphify](/docs/ingenieria/graphify/). |

Matriz detallada con responsables: [Matriz de herramientas, módulos y responsables](/docs/arranque/matriz-herramientas/).

## 9. Catálogo de módulos

| Módulo | Responsabilidad |
|---|---|
| Identidad y autenticación | Login, sesión, contraseñas, CSRF. |
| Institución y branding | Institución, sedes, jornadas, logo y color. |
| Usuarios, roles y permisos | Membresías, RBAC y delegación. |
| Estudiantes y matrículas | Estudiantes y vigencias. |
| Estructura académica | Grados, grupos, materias y periodos. |
| Asignaciones y sesiones | Docente–grupo–materia y sesiones de clase. |
| Asistencia | Registro, confirmación y corrección auditada. |
| Calificaciones | Componentes, pesos, notas y redondeo. |
| Cierre y reapertura | Cierre por institución y periodo, revisiones. |
| Dashboard e indicadores | Cumplimiento y pendientes por responsable. |
| Informes CSV | Exportaciones autorizadas y auditadas. |
| Boletines PDF | Emisión versionada e idempotente. |
| Auditoría | Registro append-only de cambios sensibles. |
| Asistente IA (Eddi) | Consultas sobre el manual y métricas agregadas autorizadas. |
| Seguridad transversal | Autorización, aislamiento, secretos y logs. |
| Despliegue y operación | CI/CD, ambientes, respaldo y runbook. |

## 10. Arquitectura y capas

- **Layered Architecture**, monolito modular (ADR-001).
- Capas: **routers, servicios, dominio, repositorios y modelos**.
- Las **reglas de cálculo y autorización** viven en servicios y dominio, **nunca** en routers ni en React.
- La **SPA se sirve desde el mismo origen** que la API para simplificar cookies y HTTPS.
- Tipos compartidos vía **contratos OpenAPI** (Swagger); generar tipos TS si el tiempo lo permite.
- **No** hay microservicios, colas ni Kubernetes en el MVP.

## 11. API y contratos

| Regla | Acuerdo |
|---|---|
| Estilo y versión | **REST JSON** bajo `/api/v1`, documentado con **OpenAPI**. |
| Formato JSON | **`snake_case`**. |
| Formato de error | `{code, message, details, request_id}`. |
| Códigos HTTP | 200/201/204, 401, 403, 404, 409, 422, 429, 500. |
| Mensajes de error | Español, con **códigos estables**. |
| Paginación | 50 por defecto, 100 máximo, orden estable. | 
| Estrategia de paginación | **Offset**. |
| Contratos | Backend propone, frontend revisa; **aprobados al cierre de S1**. |
| Mocks | Sí, controlados y generados desde **OpenAPI/Swagger**. |
| `institution_id` | **Nunca** se confía en el navegador: se deriva de la sesión. |
| Rate limit | Login y asistente. |
| Idempotencia | Lotes de asistencia y emisión de boletines. |
| Healthcheck | `/health`, sin datos sensibles. |

Ejemplo de error:

```json
{
  "code": "ATTENDANCE_ALREADY_CONFIRMED",
  "message": "La asistencia ya fue confirmada para esta sesión.",
  "details": { "session_id": "018f..." },
  "request_id": "req_01HZX..."
}
```

## 12. Fechas, zona horaria, identificadores, nulos, estados y tipos

| Tema | Regla |
|---|---|
| Fechas y horas | **ISO 8601**; almacenamiento en **UTC** (`TIMESTAMPTZ`); visualización en `America/Bogota`. |
| Fechas de calendario | Tipo `date` (sin hora). |
| Zona horaria institucional | `America/Bogota` por defecto; editable por institución. |
| Identificadores | **UUID v4**. El UUID no sustituye la autorización. |
| Identificador de estudiante | Identificador externo **único por institución**. |
| Nulos | `NULL` = dato desconocido. Una nota faltante es `NULL`, **nunca cero implícito**. |
| Asistencia sin registro | «Sin registro» **no** es «ausente». |
| Tipos numéricos | **`NUMERIC`** para notas y pesos (por ejemplo `NUMERIC(4,2)` y `NUMERIC(5,2)`). |
| Pesos | Deben sumar **100 %** por periodo y asignación. |
| Redondeo | Solo al final, con `NUMERIC`. |
| Estados | Texto con `CHECK` o enum de PostgreSQL. |
| Eliminación | **Desactivación lógica** con historial; no borrar notas ni asistencia confirmadas. |
| Auditoría | Tabla **append-only**, sin secretos. |

## 13. Seguridad y secretos

- **Autenticación:** Argon2id + **sesión opaca en servidor**.
- **Cookies:** `HttpOnly`, `Secure`, `SameSite`; **sin tokens en `localStorage`**.
- **CSRF:** token en **todas** las escrituras.
- **Sesión:** se revoca al desactivar la cuenta o cambiar privilegios.
- **Contraseñas:** mínimos razonables y rate limit de login.
- **Secretos:** nunca en Git; `.env.example` sin valores; secretos en la nube y CI.
- **Administración de credenciales y rotación:** SM/DevOps.
- **Subida de logo:** PNG/JPEG validado, máximo 2 MB, recodificado; **sin SVG**.
- **CSV injection:** neutralizar fórmulas en exportaciones.
- **CORS:** restrictivo; **mismo origen** en el MVP.
- **Datos reales:** **prohibidos** en demo, pruebas y prompts de IA.
- **Descarga de PDF:** autenticada y autorizada; **sin URL pública permanente**.
- **Logs:** con `request_id`; sin contraseñas, tokens ni datos personales innecesarios.
- **Revisión jurídica (Ley 1581 de 2012):** antes de cualquier piloto real; **no realizada** todavía.
- **IDOR y cruces entre instituciones:** pruebas negativas A contra B, **100 % aprobadas**.
- **RLS:** habilitado en PostgreSQL como defensa en profundidad; **no sustituye** la autorización de aplicación.

## 14. Pruebas y calidad

| Regla | Acuerdo |
|---|---|
| Estrategia | Unitarias, integración con PostgreSQL real, E2E, seguridad y rendimiento. |
| Matriz de casos | **CP01–CP34** como base. |
| Cobertura | Escenarios **Must** al 100 %; definir cobertura de código. |
| QA | Compartido, con responsables por flujo. |
| Defectos | Plantilla **BUG-ID** con severidad y PR de corrección. |
| Rendimiento | p95 ≤ 1,5 s en consultas y ≤ 5 s en PDF individual, con 500 estudiantes y 10 usuarios. |
| Concurrencia | Pruebas de cierre y edición de notas. |
| Salida de release | Must aprobados, cero críticos/altos abiertos, aislamiento y cloud verificados. |
| Smoke test | Login, permisos, registro, informe y boletín tras desplegar. |

Severidad de defectos:

- **Crítico:** fuga de datos, corrupción o flujo principal bloqueado.
- **Alto:** historia Must inutilizable.
- **Medio / Bajo:** degradación sin bloquear el flujo principal.

## 15. Despliegue y operación

- **Nube:** AWS con cuenta trial, pendiente de validación en **HT-008**. Alternativa admitida: PaaS de contenedores con PostgreSQL gestionado.
- **Presupuesto y cuotas:** confirmar costos y suspensión por inactividad.
- **Región y dominio:** por definir.
- **Ambientes:** local, pruebas y demo, **separados**.
- **Imagen:** Docker multi-stage con frontend compilado.
- **Despliegue:** manual desde `main` revisada; **auto-deploy apagado** tras el corte.
- **Respaldo:** copia del dataset sintético y prueba de restauración.
- **Runbook:** despliegue, migraciones, restauración y escalamiento.
- **Requisito RIWI:** URL pública en cloud, **sin túneles a local**.
- **Sustentación:** el equipo opera la demo, con acceso de respaldo.

## 16. IA y automatización

- **Uso de IA en desarrollo:** herramientas declaradas; API keys y proveedores disponibles.
- **Prohibido pegar:** secretos, credenciales o datos reales.
- **Registro de uso:** fecha, integrante, herramienta, tarea, aporte, revisión humana y evidencia (PR).
- **Revisión cruzada:** cada integrante debe poder explicar su código.
- **Asistente en el producto (EDU-35):** **obligatorio**; solo manual e indicadores agregados autorizados, sin SQL libre ni escrituras.
- **Proveedor LLM:** **OpenRouter**.
- **Fallback sin IA:** FAQ o dashboard claramente identificado.
- **Contexto del equipo (RAG):** corpus versionado; Jira como fuente de estado.
- **Decisión humana:** cálculos, permisos, cierres y estados son **reglas deterministas**.

## Referencias

- [HT-000 · Resumen de arranque](/docs/arranque/introduccion/)
- [Diccionario de datos y modelo OLTP](/docs/arranque/diccionario-datos/)
- [ADR-001 · Arquitectura](/docs/arranque/adr-001-arquitectura/)
- [ADR-002 · Base de datos](/docs/arranque/adr-002-base-datos/)
- [Requisitos de RIWI](/docs/producto/riwi/)
- [Sprint 1 · Planeación y diseño](/docs/plan/sprint-1/)
