---
title: "15. Mapa de consulta por sprint y Jira"
sidebar_label: "Mapa por sprint y Jira"
---

*Glosario técnico y de negocio v1.0 · referencia del 11/12/2026 · 15*

**Cómo usar esta sección:** si aparece una duda en una actividad, abrir su ficha de Jira y consultar las secciones indicadas. Los enlaces corresponden al backlog EDU creado para el proyecto, no al antiguo KAN.

## Sprint 1 — Planeación y diseño (11–17 diciembre)

| Actividad | Conceptos principales | Secciones |
|---|---|---|
| EDU-8 · HT-000 — Documentación inicial y estandarización | DoR/DoD, ADR, Git, herramientas, diccionario, 3FN, OLTP, seguridad, API, formatos | 5–12 |
| EDU-9 · HT-001 — Alcance | Discovery, core business, MVP, MoSCoW, criterios, valor, riesgos | 1–5 |
| EDU-10 · HT-005 — OLTP, API y arquitectura | ERD, entidades, capas, restricciones, contratos, transacciones | 6–8 |
| EDU-11 · HT-006 — UI/UX | Prototipo, wireframe, responsive, accesibilidad, estados UI | 9 |
| EDU-13 · HT-007 — Planificación Scrum | Sprint Goal, capacidad, SP, eventos, roadmap y riesgos | 5 |

## Sprint 2 — Desarrollo e integración (18–24 diciembre)

| Actividad | Conceptos principales | Secciones |
|---|---|---|
| EDU-12 · HT-002 — Repositorio y CI | GitHub Flow, Docker, lockfile, migraciones, CI, healthcheck | 6, 7, 11 |
| EDU-14 · HU-001 — Autenticación | AuthN, sesión opaca, Argon2id, cookie, expiración | 10 |
| EDU-15 · HU-002 — Configuración institucional | Tenant, sede, jornada, branding | 2–4, 6 |
| EDU-16 · HU-003 — Roles y permisos | CRUD, RBAC, scope, mínimo privilegio | 4, 8, 10 |
| EDU-17 · HU-004 — Usuarios | Membresía, roles múltiples, desactivación, último admin | 4, 7 |
| EDU-18 · HU-005 — Estructura académica | Grado, grupo, materia, año y periodo, FK | 3, 7 |
| EDU-19 · HU-006 — Estudiantes y matrículas | Vigencia, historial, identificador externo, soft delete | 3, 7 |
| EDU-20 · HU-007 — Asignaciones docentes | Asignación, scope, autorización, vigencia | 3, 4, 10 |
| EDU-21 · HT-003 — Aislamiento y auditoría | Multi-tenant, IDOR, audit trail, datos personales | 4, 6, 10 |
| EDU-22 · HU-008 — Sesiones esperadas | Fecha, bloque, plazo, clave única, registro esperado | 3, 7, 14 |
| EDU-23 · HU-009 — Registro asistencia | Estados, borrador, matrícula vigente, responsive, idempotencia | 3, 7–9 |
| EDU-24 · HU-010 — Confirmación | Completitud, transacción, corrección, auditoría | 3, 7, 10 |
| EDU-25 · HU-011 — Escala y pesos | Esquema, componentes, ponderación, validación | 3, 8, 14 |
| EDU-26 · HU-012 — Registro notas | Decimal, NULL, periodo abierto, autorización | 3, 7, 10 |
| EDU-27 · HU-013 — Cálculo ponderado | Nota final, redondeo, faltantes, pruebas unitarias | 3, 12, 14 |
| EDU-28 · HU-014 — Cierre/reapertura | Estado, revisión, transacción, concurrencia, motivo | 3, 7, 8 |
| EDU-29 · HU-015 — Dashboard | KPI, agregación SQL, cumplimiento, N/D, pendientes | 7, 9, 14 |
| EDU-30 · HU-016 — Informes y CSV | Scope, exportación, filtros, CSV injection, auditoría | 7–10 |
| EDU-31 · HU-017 — Boletín PDF | ReportLab, marca, revisión, checksum, descarga privada | 3, 6, 7, 10 |
| EDU-32 · HT-004 — Pruebas y cloud | CI/CD, PaaS, HTTPS, E2E, backup/restore, smoke test | 10–12 |

## Sprint 3 — Cierre (25–31 diciembre) y sustentación (4 de enero de 2027)

| Actividad | Conceptos principales | Secciones |
|---|---|---|
| EDU-37 · EN-001 — Documentación bilingüe | ADR, ERD, contratos, evidencia QA, README, registro IA | 5–13 |
| EDU-38 · EN-002 — Pitches y defensa | Business case, ROI, demo, release, freeze, Q&A | 1, 2, 11, 12 |

## Backlog opcional y posterior (sin compromiso de sprint)

| Actividad | Conceptos para consulta | Estado de alcance |
|---|---|---|
| EDU-33 — Importación CSV | Migración, deduplicación, validación, atomicidad | Should |
| EDU-34 — Horarios y calendario | Bloques, conflictos, agenda de sesiones | Should |
| EDU-35 — Asistente IA | LLM, grounding, cuotas, permisos, fallback | Must (14/12/2026) |
| EDU-36 — Boletines lote | PDF, lotes, revisión, descarga | Should |
| EDU-39 — Convivencia y orientación | Datos sensibles, finalidad, seguimiento | Futuro |
| EDU-40 — Certificados | Folio, verificación, autorización | Futuro |
| EDU-41 — Archivo y analítica | OLAP, ETL, retención, desidentificación | Futuro |
| EDU-42 — Portal acudiente | Vínculo autorizado, mínimo privilegio | Futuro |
| EDU-43 — Integraciones | API externa, contratos, mapeo, reintentos | Futuro |
| EDU-44 — Operación SaaS | Suscripción, onboarding, soporte, unit economics | Futuro |
